import 'dart:convert';
import 'dart:io';

import 'package:json_schema/json_schema.dart';
import 'package:path/path.dart' as p;
import 'package:rfc_6901/rfc_6901.dart';

typedef JsonMap = Map<String, dynamic>;

const _targetDraft = 'http://json-schema.org/draft-07/schema#';
const _binaryFormats = {'binary', 'byte'};

/// Strict JSON Schema Draft 7 keyword allowlist.
/// Anything outside this set (e.g. `error`, `nullable`, `example`, `xml`,
/// `discriminator`, `x-*`) is automatically stripped.
const _draft7Keywords = {
  // Core & metadata
  r'$schema', r'$id', r'$ref', r'$comment', 'definitions',
  'title', 'description', 'default', 'readOnly', 'writeOnly', 'examples',
  // Type & value validation
  'type', 'enum', 'const',
  // Numeric
  'multipleOf', 'maximum', 'exclusiveMaximum', 'minimum', 'exclusiveMinimum',
  // String
  'maxLength', 'minLength', 'pattern', 'format',
  'contentEncoding', 'contentMediaType',
  // Array
  'items', 'additionalItems', 'maxItems', 'minItems', 'uniqueItems', 'contains',
  // Object
  'maxProperties', 'minProperties', 'required', 'properties',
  'patternProperties', 'additionalProperties', 'dependencies', 'propertyNames',
  // Conditionals & combinators
  'if', 'then', 'else', 'allOf', 'anyOf', 'oneOf', 'not',
};

/// Keywords whose child map keys are user-defined names, not schema keywords.
const _schemaMapKeywords = {'properties', 'patternProperties', 'definitions'};

const _schemaListKeywords = {'allOf', 'anyOf', 'oneOf'};

const _nestedSchemaKeywords = {
  'additionalProperties',
  'additionalItems',
  'contains',
  'propertyNames',
  'if',
  'then',
  'else',
  'not',
};

final _jsonEncoder = const JsonEncoder.withIndent('  ');

Future<void> main(List<String> args) async {
  final inputPath = args.isNotEmpty ? args[0] : p.join('.', 'openapi.json');
  final outputDir = args.length > 1 ? args[1] : p.join('.', 'schemas');

  final rawDoc = await _readJsonFile(inputPath);
  final schemas = _extractComponentSchemas(rawDoc);
  final knownSchemas = schemas.keys.toSet();

  // 1. Normalize bare/inconsistent $ref values across the entire document.
  _normalizeRefs(rawDoc, knownSchemas);

  // 2. Prepare clean output directory.
  final outDir = Directory(outputDir);
  if (await outDir.exists()) {
    await outDir.delete(recursive: true);
  }
  await outDir.create(recursive: true);

  var count = 0;

  for (final entry in schemas.entries) {
    final modelName = entry.key;
    if (entry.value is! Map) continue;

    final rootRef = '#/components/schemas/$modelName';
    final hoistedDefs = <String, String>{}; // ref -> defName
    final cyclicWarnings = <String>{};

    // 3. Inline all $ref pointers with cycle detection.
    final inlined = _dereference(
      entry.value,
      rootDoc: rawDoc,
      rootRef: rootRef,
      visiting: {rootRef},
      hoistedDefs: hoistedDefs,
      cyclicWarnings: cyclicWarnings,
    );

    if (inlined is! JsonMap) continue;

    // Resolve any non-root cyclic targets into Draft 7 `definitions`.
    if (hoistedDefs.isNotEmpty) {
      final definitions = <String, dynamic>{};
      final queue = hoistedDefs.entries.toList();
      final processed = <String>{};

      while (queue.isNotEmpty) {
        final item = queue.removeAt(0);
        if (!processed.add(item.key)) continue;

        final target = _resolvePointer(rawDoc, item.key);
        if (target == null) continue;

        final resolvedDef = _dereference(
          target,
          rootDoc: rawDoc,
          rootRef: rootRef,
          visiting: {rootRef, item.key},
          hoistedDefs: hoistedDefs,
          cyclicWarnings: cyclicWarnings,
        );
        definitions[item.value] = _toDraft7(resolvedDef, isRoot: false);

        for (final extra in hoistedDefs.entries) {
          if (!processed.contains(extra.key)) queue.add(extra);
        }
      }

      if (definitions.isNotEmpty) {
        inlined['definitions'] = definitions;
      }
    }

    // 4. Convert OpenAPI 3.0 / 3.1 quirks to strict Draft 7 & strip custom keys.
    final draft7 = _toDraft7(inlined, isRoot: true) as JsonMap;

    // 5. Extract & strip binary/file fields.
    final binaryFields = _extractAndStripBinaryFields(draft7);
    if (!binaryFields.isEmpty) {
      await _writeJsonFile(
        p.join(outputDir, '$modelName.binary.json'),
        binaryFields.toJson(),
      );
    }

    // 6. Assemble standalone root schema.
    final finalSchema =
        <String, dynamic>{
            r'$schema': _targetDraft,
            r'$id': modelName,
            'title': draft7['title'] is String ? draft7['title'] : modelName,
            ...draft7,
          }
          ..[r'$schema'] = _targetDraft
          ..[r'$id'] = modelName;

    // 7. Verify strict Draft 7 compliance using `package:json_schema`.
    JsonSchema.create(finalSchema);

    if (cyclicWarnings.isNotEmpty) {
      stderr.writeln(
        '[circular-ref] $modelName handled cycle(s): ${cyclicWarnings.join(', ')}',
      );
    }

    await _writeJsonFile(p.join(outputDir, '$modelName.json'), finalSchema);
    count++;
  }

  stdout.writeln('Generated $count standalone Draft 7 schemas in $outputDir');
}

void _normalizeRefs(dynamic node, Set<String> knownSchemas) {
  if (node is List) {
    for (final item in node) {
      _normalizeRefs(item, knownSchemas);
    }
    return;
  }
  if (node is! Map) return;

  final ref = node[r'$ref'];
  if (ref is String) {
    final trimmed = ref.trim();
    final isStandardInternal = trimmed.startsWith('#/');
    final isExternalUrl =
        trimmed.startsWith('http://') || trimmed.startsWith('https://');

    if (!isStandardInternal && !isExternalUrl) {
      final bareName = trimmed
          .replaceFirst(RegExp(r'^\./'), '')
          .replaceFirst(RegExp(r'^#?/?components/schemas/'), '');
      if (knownSchemas.contains(bareName)) {
        node[r'$ref'] = '#/components/schemas/$bareName';
      }
    }
  }

  for (final value in node.values) {
    _normalizeRefs(value, knownSchemas);
  }
}

dynamic _dereference(
  dynamic node, {
  required JsonMap rootDoc,
  required String rootRef,
  required Set<String> visiting,
  required Map<String, String> hoistedDefs,
  required Set<String> cyclicWarnings,
}) {
  if (node is List) {
    return node
        .map(
          (item) => _dereference(
            item,
            rootDoc: rootDoc,
            rootRef: rootRef,
            visiting: visiting,
            hoistedDefs: hoistedDefs,
            cyclicWarnings: cyclicWarnings,
          ),
        )
        .toList();
  }
  if (node is! Map) return node;

  final map = Map<String, dynamic>.from(node);
  final ref = map[r'$ref'];

  if (ref is String && ref.startsWith('#/')) {
    // Cycle detected -> rewrite to a valid standalone Draft 7 self/local $ref.
    if (visiting.contains(ref)) {
      cyclicWarnings.add(ref);
      if (ref == rootRef) {
        return <String, dynamic>{r'$ref': '#'};
      }
      final defName = hoistedDefs.putIfAbsent(ref, () => ref.split('/').last);
      return <String, dynamic>{r'$ref': '#/definitions/$defName'};
    }

    final target = _resolvePointer(rootDoc, ref);
    if (target == null) {
      return map; // Unresolvable ref left intact
    }

    final resolved = _dereference(
      target,
      rootDoc: rootDoc,
      rootRef: rootRef,
      visiting: {...visiting, ref},
      hoistedDefs: hoistedDefs,
      cyclicWarnings: cyclicWarnings,
    );

    // Preserve OpenAPI 3.1 sibling keywords alongside $ref (e.g. description, nullable).
    if (resolved is JsonMap && map.length > 1) {
      final siblings = <String, dynamic>{
        for (final e in map.entries)
          if (e.key != r'$ref')
            e.key: _dereference(
              e.value,
              rootDoc: rootDoc,
              rootRef: rootRef,
              visiting: visiting,
              hoistedDefs: hoistedDefs,
              cyclicWarnings: cyclicWarnings,
            ),
      };
      return <String, dynamic>{...resolved, ...siblings};
    }

    return resolved;
  }

  return <String, dynamic>{
    for (final e in map.entries)
      e.key: _dereference(
        e.value,
        rootDoc: rootDoc,
        rootRef: rootRef,
        visiting: visiting,
        hoistedDefs: hoistedDefs,
        cyclicWarnings: cyclicWarnings,
      ),
  };
}

dynamic _resolvePointer(JsonMap rootDoc, String ref) {
  final pointerExpr = Uri.decodeComponent(
    ref.substring(1),
  ); // strip leading '#'
  try {
    return JsonPointer(pointerExpr).read(rootDoc);
  } catch (_) {
    return null;
  }
}

dynamic _toDraft7(dynamic node, {required bool isRoot}) {
  if (node is List) {
    return node.map((item) => _toDraft7(item, isRoot: false)).toList();
  }
  if (node is! Map) return node;

  final src = Map<String, dynamic>.from(node);

  // OpenAPI 3.1 `$defs` -> Draft 7 `definitions`
  if (src.containsKey(r'$defs') && !src.containsKey('definitions')) {
    src['definitions'] = src.remove(r'$defs');
  }
  if (src[r'$ref'] is String) {
    src[r'$ref'] = (src[r'$ref'] as String).replaceFirst(
      '#/\$defs/',
      '#/definitions/',
    );
  }

  // OpenAPI 3.1 `prefixItems` -> Draft 7 tuple `items`
  if (src.containsKey('prefixItems') && !src.containsKey('items')) {
    src['items'] = src.remove('prefixItems');
  }

  // Draft 4 / OpenAPI 3.0 boolean exclusiveMinimum & exclusiveMaximum -> numeric
  _convertExclusiveBound(src, 'exclusiveMinimum', 'minimum');
  _convertExclusiveBound(src, 'exclusiveMaximum', 'maximum');

  // OpenAPI 3.0 `nullable: true` -> Draft 7 null type / anyOf
  if (src.remove('nullable') == true) {
    _applyNullable(src);
  }

  // Build strict Draft 7 output (drops `error`, `xml`, `discriminator`, `x-*`, etc.)
  final out = <String, dynamic>{};

  for (final entry in src.entries) {
    final key = entry.key;
    final value = entry.value;

    if (!_draft7Keywords.contains(key)) continue;
    if (!isRoot && (key == r'$id' || key == r'$schema')) continue;

    if (_schemaMapKeywords.contains(key) && value is Map) {
      out[key] = <String, dynamic>{
        for (final sub in value.entries)
          sub.key.toString(): _toDraft7(sub.value, isRoot: false),
      };
    } else if (_schemaListKeywords.contains(key) && value is List) {
      out[key] = value.map((s) => _toDraft7(s, isRoot: false)).toList();
    } else if (key == 'items') {
      out[key] = _toDraft7(value, isRoot: false);
    } else if (_nestedSchemaKeywords.contains(key) && value is Map) {
      out[key] = _toDraft7(value, isRoot: false);
    } else if (key == 'dependencies' && value is Map) {
      out[key] = <String, dynamic>{
        for (final sub in value.entries)
          sub.key.toString(): sub.value is Map
              ? _toDraft7(sub.value, isRoot: false)
              : sub.value,
      };
    } else {
      out[key] = value;
    }
  }

  return out;
}

void _convertExclusiveBound(
  JsonMap schema,
  String exclusiveKey,
  String boundKey,
) {
  final exclusive = schema[exclusiveKey];
  if (exclusive is! bool) return;

  if (exclusive && schema[boundKey] is num) {
    schema[exclusiveKey] = schema.remove(boundKey);
  } else {
    schema.remove(exclusiveKey);
  }
}

void _applyNullable(JsonMap schema) {
  final type = schema['type'];
  if (type is String) {
    if (type != 'null') schema['type'] = [type, 'null'];
  } else if (type is List) {
    if (!type.contains('null')) schema['type'] = [...type, 'null'];
  } else if (schema['anyOf'] is List) {
    schema['anyOf'] = [
      ...(schema['anyOf'] as List),
      {'type': 'null'},
    ];
  } else if (schema['oneOf'] is List) {
    schema['oneOf'] = [
      ...(schema['oneOf'] as List),
      {'type': 'null'},
    ];
  } else if (schema['allOf'] is List) {
    final allOf = schema.remove('allOf');
    schema['anyOf'] = [
      {'allOf': allOf},
      {'type': 'null'},
    ];
  }

  if (schema['enum'] is List) {
    final values = schema['enum'] as List;
    if (!values.contains(null)) schema['enum'] = [...values, null];
  }
}

class BinaryFieldReport {
  BinaryFieldReport(this.fileFields, this.requiredFileFields);

  final List<String> fileFields;
  final List<String> requiredFileFields;

  bool get isEmpty => fileFields.isEmpty && requiredFileFields.isEmpty;

  JsonMap toJson() => {
    'fileFields': fileFields,
    'requiredFileFields': requiredFileFields,
  };
}

bool _isBinarySchema(dynamic prop) {
  if (prop is! Map) return false;
  final format = prop['format'];
  if (format is String && _binaryFormats.contains(format)) return true;

  final mediaType = prop['contentMediaType'];
  if (mediaType is String && mediaType.startsWith('image/')) return true;

  // Handle arrays of files (e.g. `type: array, items: { format: binary }`)
  if (prop['type'] == 'array' && _isBinarySchema(prop['items'])) return true;

  return false;
}

BinaryFieldReport _extractAndStripBinaryFields(JsonMap schema) {
  final fileFields = <String>[];
  final requiredFileFields = <String>[];

  final props = schema['properties'];
  if (props is! Map) return BinaryFieldReport(fileFields, requiredFileFields);

  final requiredList = schema['required'];
  final requiredSet = requiredList is List
      ? requiredList.whereType<String>().toSet()
      : <String>{};

  final toRemove = <String>[];
  for (final entry in props.entries) {
    final key = entry.key.toString();
    if (_isBinarySchema(entry.value)) {
      fileFields.add(key);
      if (requiredSet.remove(key)) {
        requiredFileFields.add(key);
      }
      toRemove.add(key);
    }
  }

  for (final key in toRemove) {
    props.remove(key);
  }

  if (requiredList is List) {
    if (requiredSet.isNotEmpty) {
      schema['required'] = requiredSet.toList();
    } else {
      schema.remove('required');
    }
  }

  return BinaryFieldReport(fileFields, requiredFileFields);
}

JsonMap _extractComponentSchemas(JsonMap doc) {
  final components = doc['components'];
  if (components is! Map || components['schemas'] is! Map) {
    throw StateError('No components.schemas found in OpenAPI document.');
  }
  return Map<String, dynamic>.from(components['schemas'] as Map);
}

Future<JsonMap> _readJsonFile(String filePath) async {
  final content = await File(filePath).readAsString();
  final decoded = jsonDecode(content);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException('Expected a JSON object in $filePath');
  }
  return decoded;
}

Future<void> _writeJsonFile(String filePath, JsonMap data) async {
  await File(filePath).writeAsString('${_jsonEncoder.convert(data)}\n');
}
