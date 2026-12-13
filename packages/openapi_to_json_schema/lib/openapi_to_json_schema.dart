import 'package:json_schema/json_schema.dart';
import 'package:rfc_6901/rfc_6901.dart';

typedef JsonMap = Map<String, dynamic>;

const targetDraft7Schema = 'http://json-schema.org/draft-07/schema#';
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

/// Metadata keywords stripped in [SchemaGenerationMode.dartCode] to avoid
/// bloating AOT binaries with dead strings that do not affect validation.
const _dartCodeStrippedKeywords = {
  'title',
  'description',
  'examples',
  'example',
  r'$comment',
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

/// Output mode for OpenAPI to JSON Schema Draft 7 conversion.
enum SchemaGenerationMode {
  /// Pure denormalization and Draft 7 conversion with no stripping.
  /// Suitable for CLI export and standalone JSON Schema files.
  normal,

  /// Denormalizes to Draft 7, then adapts the schema for Dart runtime
  /// validation:
  /// - rewrites binary/file fields to `boolean` (or `['boolean', 'null']` when
  ///   optional or nullable) and reports their names in [GeneratedJsonSchema.fileFields]
  /// - allows `null` on optional (non-required) object properties so Dart
  ///   `toJson()` maps validate cleanly
  /// - strips dead metadata (`title`, `description`, `examples`, `$comment`)
  dartCode,
}

/// Result of converting a single OpenAPI schema to standalone JSON Schema Draft 7.
class GeneratedJsonSchema {
  const GeneratedJsonSchema({
    required this.schema,
    this.fileFields = const {},
    this.cyclicWarnings = const {},
  });

  final JsonMap schema;
  final Set<String> fileFields;
  final Set<String> cyclicWarnings;
}

/// Denormalizes schemas from an OpenAPI 3.x document into standalone JSON
/// Schema Draft 7 schemas.
///
/// Normalizes `$ref` pointers across a copy of the OpenAPI document once so
/// converting many models from the same document is fast.
class OpenApiSchemaDenormalizer {
  OpenApiSchemaDenormalizer(JsonMap openApiDoc)
    : _rootDoc = _deepCopyMap(openApiDoc) {
    _knownSchemas = _extractComponentSchemaNames(_rootDoc);
    _normalizeRefs(_rootDoc, _knownSchemas);
  }

  final JsonMap _rootDoc;
  late final Set<String> _knownSchemas;

  /// All component schemas under `components.schemas`, or empty if absent.
  JsonMap get componentSchemas {
    final components = _rootDoc['components'];
    if (components is! Map || components['schemas'] is! Map) {
      return <String, dynamic>{};
    }
    return Map<String, dynamic>.from(components['schemas'] as Map);
  }

  /// Converts a named component from `components.schemas`.
  GeneratedJsonSchema convertComponent(
    String modelName, {
    String? id,
    SchemaGenerationMode mode = SchemaGenerationMode.normal,
    bool validate = true,
  }) {
    final raw = componentSchemas[modelName];
    if (raw is! Map) {
      throw ArgumentError(
        'Component schema "$modelName" not found or is not an object.',
      );
    }
    return convertSchema(
      Map<String, dynamic>.from(raw),
      id: id ?? modelName,
      rootRef: '#/components/schemas/$modelName',
      mode: mode,
      validate: validate,
    );
  }

  /// Converts every object/map component under `components.schemas`.
  Map<String, GeneratedJsonSchema> convertAllComponents({
    SchemaGenerationMode mode = SchemaGenerationMode.normal,
    bool validate = true,
  }) {
    final results = <String, GeneratedJsonSchema>{};
    for (final entry in componentSchemas.entries) {
      if (entry.value is! Map) continue;
      results[entry.key] = convertComponent(
        entry.key,
        mode: mode,
        validate: validate,
      );
    }
    return results;
  }

  /// Converts an arbitrary OpenAPI schema (component, inline object, or query
  /// parameter schema) into a standalone JSON Schema Draft 7 document.
  GeneratedJsonSchema convertSchema(
    JsonMap rawSchema, {
    required String id,
    String? rootRef,
    SchemaGenerationMode mode = SchemaGenerationMode.normal,
    bool validate = true,
  }) {
    final working = _deepCopyMap(rawSchema);
    _normalizeRefs(working, _knownSchemas);

    final effectiveRootRef = rootRef ?? '#/inline/$id';
    final hoistedDefs = <String, String>{}; // ref -> safeDefName
    final usedDefNames = <String>{};
    final cyclicWarnings = <String>{};

    // 1. Inline all $ref pointers with cycle detection.
    final inlined = _dereference(
      working,
      rootDoc: _rootDoc,
      rootRef: effectiveRootRef,
      visiting: {effectiveRootRef},
      hoistedDefs: hoistedDefs,
      usedDefNames: usedDefNames,
      cyclicWarnings: cyclicWarnings,
    );

    final inlinedMap = inlined is JsonMap ? inlined : <String, dynamic>{};

    // Resolve any non-root cyclic targets into Draft 7 `definitions`.
    if (hoistedDefs.isNotEmpty) {
      final existingDefs = inlinedMap['definitions'] is Map
          ? Map<String, dynamic>.from(inlinedMap['definitions'] as Map)
          : <String, dynamic>{};
      final queue = hoistedDefs.entries.toList();
      final processed = <String>{};

      while (queue.isNotEmpty) {
        final item = queue.removeAt(0);
        if (!processed.add(item.key)) continue;

        final target = _resolvePointer(_rootDoc, item.key);
        if (target == null) continue;

        final resolvedDef = _dereference(
          target,
          rootDoc: _rootDoc,
          rootRef: effectiveRootRef,
          visiting: {effectiveRootRef, item.key},
          hoistedDefs: hoistedDefs,
          usedDefNames: usedDefNames,
          cyclicWarnings: cyclicWarnings,
        );
        existingDefs[item.value] = _toDraft7(resolvedDef, isRoot: false);

        for (final extra in hoistedDefs.entries) {
          if (!processed.contains(extra.key)) queue.add(extra);
        }
      }

      if (existingDefs.isNotEmpty) {
        inlinedMap['definitions'] = existingDefs;
      }
    }

    // 2. Shared Draft 7 conversion (DRY for both `normal` and `dartCode`).
    final draft7 = _toDraft7(inlinedMap, isRoot: true) as JsonMap;

    // 3. Assemble standalone Draft 7 root schema.
    final safeId = _uriSafeId(id);
    final finalSchema =
        <String, dynamic>{
            r'$schema': targetDraft7Schema,
            r'$id': safeId,
            if (mode == SchemaGenerationMode.normal)
              'title': draft7['title'] is String ? draft7['title'] : id,
            ...draft7,
          }
          ..[r'$schema'] = targetDraft7Schema
          ..[r'$id'] = safeId;

    // 4. Mode-specific post-processing (only for `dartCode`).
    var fileFields = const <String>{};
    if (mode == SchemaGenerationMode.dartCode) {
      fileFields = _transformForDartCode(finalSchema);
    }

    // 5. Verify strict Draft 7 compliance using `package:json_schema`.
    if (validate) {
      JsonSchema.create(finalSchema, schemaVersion: SchemaVersion.draft7);
    }

    return GeneratedJsonSchema(
      schema: finalSchema,
      fileFields: fileFields,
      cyclicWarnings: cyclicWarnings,
    );
  }
}

/// Convenience helper to convert every component schema in [openApiDoc].
Map<String, GeneratedJsonSchema> convertOpenApiDocument(
  JsonMap openApiDoc, {
  SchemaGenerationMode mode = SchemaGenerationMode.normal,
  bool validate = true,
}) => OpenApiSchemaDenormalizer(
  openApiDoc,
).convertAllComponents(mode: mode, validate: validate);

Set<String> _extractComponentSchemaNames(JsonMap doc) {
  final components = doc['components'];
  if (components is! Map || components['schemas'] is! Map) {
    return const <String>{};
  }
  return (components['schemas'] as Map).keys.map((k) => '$k').toSet();
}

dynamic _deepCopy(dynamic value) {
  if (value is Map) {
    return _deepCopyMap(value);
  }
  if (value is List) {
    return value.map(_deepCopy).toList();
  }
  return value;
}

JsonMap _deepCopyMap(Map<dynamic, dynamic> map) => <String, dynamic>{
  for (final entry in map.entries) entry.key.toString(): _deepCopy(entry.value),
};

String _uriSafeId(String id) {
  final parsed = Uri.tryParse(id);
  if (parsed != null && !id.contains('[') && !id.contains(']')) {
    return id;
  }
  return Uri.encodeComponent(id);
}

String _decodeRefSegment(String value) {
  try {
    return Uri.decodeComponent(value);
  } catch (_) {
    return value;
  }
}

String _safeDefName(String ref, Set<String> used) {
  final raw = _decodeRefSegment(ref.split('/').last);
  final base = raw.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
  final candidateBase = base.isEmpty ? 'def' : base;
  var candidate = candidateBase;
  for (var i = 2; !used.add(candidate); i++) {
    candidate = '${candidateBase}_$i';
  }
  return candidate;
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
  required Set<String> usedDefNames,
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
            usedDefNames: usedDefNames,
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
      final defName = hoistedDefs.putIfAbsent(
        ref,
        () => _safeDefName(ref, usedDefNames),
      );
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
      usedDefNames: usedDefNames,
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
              usedDefNames: usedDefNames,
              cyclicWarnings: cyclicWarnings,
            ),
      };
      return <String, dynamic>{...resolved, ...siblings};
    }

    return resolved;
  }

  // Handle OpenAPI `discriminator` on `oneOf` before `$ref`s are inlined so
  // Draft 7 `oneOf` matches exactly one variant instead of multiple.
  final discriminator = map['discriminator'];
  final oneOf = map['oneOf'];
  if (discriminator is Map &&
      discriminator['propertyName'] is String &&
      oneOf is List) {
    final propertyName = discriminator['propertyName'] as String;
    final mapping = discriminator['mapping'] is Map
        ? <String, String>{
            for (final e in (discriminator['mapping'] as Map).entries)
              if (e.value is String) e.key.toString(): e.value as String,
          }
        : const <String, String>{};
    final mappedTargets = mapping.values.toSet();

    final dereferencedOneOf = <dynamic>[];
    for (final item in oneOf) {
      final itemRef = item is Map && item[r'$ref'] is String
          ? item[r'$ref'] as String
          : null;
      final resolvedItem = _dereference(
        item,
        rootDoc: rootDoc,
        rootRef: rootRef,
        visiting: visiting,
        hoistedDefs: hoistedDefs,
        usedDefNames: usedDefNames,
        cyclicWarnings: cyclicWarnings,
      );
      if (itemRef != null &&
          resolvedItem is JsonMap &&
          !resolvedItem.containsKey(r'$ref')) {
        final tags = <String>[
          for (final entry in mapping.entries)
            if (entry.value == itemRef) entry.key,
        ];
        final schemaName = itemRef.split('/').last;
        if (!mappedTargets.contains(itemRef) &&
            !mapping.containsKey(schemaName)) {
          tags.add(schemaName);
        }
        if (tags.isNotEmpty) {
          _pinDiscriminator(resolvedItem, propertyName, tags);
        }
      }
      dereferencedOneOf.add(resolvedItem);
    }

    return <String, dynamic>{
      for (final e in map.entries)
        e.key: e.key == 'oneOf'
            ? dereferencedOneOf
            : _dereference(
                e.value,
                rootDoc: rootDoc,
                rootRef: rootRef,
                visiting: visiting,
                hoistedDefs: hoistedDefs,
                usedDefNames: usedDefNames,
                cyclicWarnings: cyclicWarnings,
              ),
    };
  }

  return <String, dynamic>{
    for (final e in map.entries)
      e.key: _dereference(
        e.value,
        rootDoc: rootDoc,
        rootRef: rootRef,
        visiting: visiting,
        hoistedDefs: hoistedDefs,
        usedDefNames: usedDefNames,
        cyclicWarnings: cyclicWarnings,
      ),
  };
}

void _pinDiscriminator(
  JsonMap variant,
  String propertyName,
  List<String> tags,
) {
  final props = variant['properties'];
  if (props is! Map) return;
  final prop = props[propertyName];
  if (prop is! Map) return;
  if (prop.containsKey('const') || prop.containsKey('enum')) return;

  final updatedProps = Map<String, dynamic>.from(props);
  final updatedProp = Map<String, dynamic>.from(prop);
  if (tags.length == 1) {
    updatedProp['const'] = tags.single;
  } else {
    updatedProp['enum'] = tags;
  }
  updatedProps[propertyName] = updatedProp;
  variant['properties'] = updatedProps;
}

dynamic _resolvePointer(JsonMap rootDoc, String ref) {
  final pointerExpr = _decodeRefSegment(ref.substring(1)); // strip leading '#'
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
      r'#/$defs/',
      '#/definitions/',
    );
  }

  // OpenAPI 3.1 `prefixItems` (+ `items`) -> Draft 7 tuple `items` (+ `additionalItems`)
  if (src.containsKey('prefixItems')) {
    final prefixItems = src.remove('prefixItems');
    if (src.containsKey('items') && !src.containsKey('additionalItems')) {
      src['additionalItems'] = src.remove('items');
    }
    src['items'] = prefixItems;
  }

  // OpenAPI 3.1 `dependentRequired` / `dependentSchemas` -> Draft 7 `dependencies`
  if (src.containsKey('dependentRequired') ||
      src.containsKey('dependentSchemas')) {
    final deps = src['dependencies'] is Map
        ? Map<String, dynamic>.from(src['dependencies'] as Map)
        : <String, dynamic>{};
    if (src.remove('dependentRequired') case final Map depReq) {
      for (final e in depReq.entries) {
        deps[e.key.toString()] = e.value;
      }
    }
    if (src.remove('dependentSchemas') case final Map depSchemas) {
      for (final e in depSchemas.entries) {
        deps[e.key.toString()] = e.value;
      }
    }
    if (deps.isNotEmpty) {
      src['dependencies'] = deps;
    }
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
      final converted = value
          .map((s) => _toDraft7(s, isRoot: false))
          .where(
            (s) =>
                !(key == 'allOf' &&
                    s is Map &&
                    s.length == 1 &&
                    s[r'$ref'] == '#'),
          )
          .toList();
      if (key == 'allOf' && converted.isEmpty) continue;
      out[key] = converted;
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

bool _allowsNull(dynamic schema) {
  if (schema is! Map) return false;
  final type = schema['type'];
  if (type == 'null') return true;
  if (type is List && type.contains('null')) return true;
  if (schema['anyOf'] is List && (schema['anyOf'] as List).any(_allowsNull)) {
    return true;
  }
  if (schema['oneOf'] is List && (schema['oneOf'] as List).any(_allowsNull)) {
    return true;
  }
  if (schema['enum'] is List && (schema['enum'] as List).contains(null)) {
    return true;
  }
  return false;
}

void _applyNullable(JsonMap schema) {
  if (_allowsNull(schema)) return;

  if (schema.containsKey(r'$ref')) {
    final copy = Map<String, dynamic>.from(schema);
    schema
      ..clear()
      ..['anyOf'] = [
        copy,
        {'type': 'null'},
      ];
    return;
  }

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
    final oneOf = schema.remove('oneOf');
    schema['anyOf'] = [
      {'oneOf': oneOf},
      {'type': 'null'},
    ];
  } else if (schema['allOf'] is List) {
    final allOf = schema.remove('allOf');
    schema['anyOf'] = [
      {'allOf': allOf},
      {'type': 'null'},
    ];
  }

  if (schema.containsKey('const')) {
    final value = schema.remove('const');
    schema['enum'] = [value, null];
  } else if (schema['enum'] is List) {
    final values = schema['enum'] as List;
    if (!values.contains(null)) schema['enum'] = [...values, null];
  }
}

bool _isNullSchema(dynamic schema) =>
    schema is Map && schema.length == 1 && schema['type'] == 'null';

bool _isBinarySchema(dynamic prop) {
  if (prop is! Map) return false;
  final format = prop['format'];
  if (format is String && _binaryFormats.contains(format)) return true;

  final mediaType = prop['contentMediaType'];
  if (mediaType is String && mediaType.startsWith('image/')) return true;

  // Arrays of files (e.g. `type: array` or `['array', 'null']`, `items: { format: binary }`)
  final type = prop['type'];
  final isArray = type == 'array' || (type is List && type.contains('array'));
  if (isArray && _isBinarySchema(prop['items'])) return true;

  // Nullable binary via `anyOf` / `oneOf` (e.g. FastAPI `UploadFile | None`)
  for (final key in const ['anyOf', 'oneOf']) {
    final branches = prop[key];
    if (branches is List && branches.isNotEmpty) {
      final nonNull = branches.where((b) => !_isNullSchema(b)).toList();
      if (nonNull.isNotEmpty && nonNull.every(_isBinarySchema)) {
        return true;
      }
    }
  }

  return false;
}

/// Post-processing pass for [SchemaGenerationMode.dartCode]:
/// 1. Converts binary/file properties to `boolean` (required) or
///    `['boolean', 'null']` (optional/nullable) and collects top-level `fileFields`.
/// 2. Makes non-required object properties nullable so Dart `toJson()` maps
///    with unset nullable fields validate cleanly.
/// 3. Strips dead metadata (`title`, `description`, `examples`, `example`, `$comment`).
Set<String> _transformForDartCode(JsonMap root) {
  final fileFields = <String>{};
  _transformDartNode(root, rootFileFields: fileFields, isRootObject: true);
  return fileFields;
}

void _transformDartNode(
  dynamic node, {
  required Set<String> rootFileFields,
  required bool isRootObject,
}) {
  if (node is List) {
    for (final item in node) {
      _transformDartNode(
        item,
        rootFileFields: rootFileFields,
        isRootObject: false,
      );
    }
    return;
  }
  if (node is! Map<String, dynamic>) return;

  for (final key in _dartCodeStrippedKeywords) {
    node.remove(key);
  }

  final requiredSet = node['required'] is List
      ? (node['required'] as List).whereType<String>().toSet()
      : const <String>{};

  final props = node['properties'];
  if (props is Map<String, dynamic>) {
    for (final key in props.keys.toList()) {
      final propVal = props[key];
      if (_isBinarySchema(propVal)) {
        if (isRootObject) {
          rootFileFields.add(key);
        }
        final isRequiredAndNonNull =
            requiredSet.contains(key) && !_allowsNull(propVal);
        props[key] = isRequiredAndNonNull
            ? <String, dynamic>{'type': 'boolean'}
            : <String, dynamic>{
                'type': ['boolean', 'null'],
              };
        continue;
      }

      _transformDartNode(
        propVal,
        rootFileFields: rootFileFields,
        isRootObject: false,
      );

      if (!requiredSet.contains(key) &&
          propVal is Map<String, dynamic> &&
          propVal.isNotEmpty) {
        _applyNullable(propVal);
      }
    }
  }

  for (final entry in node.entries) {
    final key = entry.key;
    final value = entry.value;
    if (key == 'properties') continue;

    if (key == 'allOf' && value is List) {
      for (final branch in value) {
        _transformDartNode(
          branch,
          rootFileFields: rootFileFields,
          isRootObject: isRootObject,
        );
      }
    } else if (_schemaMapKeywords.contains(key) && value is Map) {
      for (final sub in value.values) {
        _transformDartNode(
          sub,
          rootFileFields: rootFileFields,
          isRootObject: false,
        );
      }
    } else if (_schemaListKeywords.contains(key) && value is List) {
      for (final sub in value) {
        _transformDartNode(
          sub,
          rootFileFields: rootFileFields,
          isRootObject: false,
        );
      }
    } else if (key == 'items' || _nestedSchemaKeywords.contains(key)) {
      _transformDartNode(
        value,
        rootFileFields: rootFileFields,
        isRootObject: false,
      );
    } else if (key == 'dependencies' && value is Map) {
      for (final sub in value.values) {
        if (sub is Map<String, dynamic>) {
          _transformDartNode(
            sub,
            rootFileFields: rootFileFields,
            isRootObject: false,
          );
        }
      }
    }
  }
}
