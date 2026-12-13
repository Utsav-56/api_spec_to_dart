import 'package:code_builder/code_builder.dart';
import 'package:swagger_to_dart/src/code/string.dart';
import 'package:swagger_to_dart/src/utils/openapi_to_json_schema_convertor.dart';
import 'package:swagger_to_dart/swagger_to_dart.dart';

class RegularModelGeneratorStrategy
    extends ModelGeneratorStrategy<MapEntry<String, OpenApiSchemas>> {
  const RegularModelGeneratorStrategy(super.context);

  /// [name] is the class name as is (inline models are named before they
  /// are built); components look theirs up. Without [inlineModels] (query
  /// parameters), inline objects stay `Map<String, dynamic>`.
  @override
  Library build(
    MapEntry<String, OpenApiSchemas> model, {
    String? name,
    bool inlineModels = true,
  }) {
    final title = model.value.title;
    final properties = model.value.properties ?? {};
    final names = Renaming.instance.propertyNames(properties.keys);

    String effectiveTitle = title ?? model.key;

    final prefixes = context.config.model.removeModelPrefixes;
    final className =
        name ??
        context.componentClassNames[model.key] ??
        Renaming.instance.renameClass(
          effectiveTitle,
          removePrefixes: prefixes.isNotEmpty ? prefixes : null,
        );

    final filename = Renaming.instance.renameFile(className);
    final generatedProperties = [
      for (final entry in properties.entries)
        context.extension.propertyGenerator.build(
          entry,
          className: className,
          name: names[entry.key],
          required: (model.value.required_ ?? []).contains(entry.key),
          inlineModels: inlineModels,
        ),
    ];

    final validatorCode = _buildValidatorCode(
      model,
      className: className,
      isComponent: name == null,
    );

    return Library(
      (b) => b
        ..name = filename
        ..directives.addAll([
          for (final import in context.config.imports?.globalImports ?? [])
            Directive.import(import),
          Directive.import('exports.dart'),
          Directive.part('$filename.freezed.dart'),
          Directive.part('$filename.g.dart'),
        ])
        ..body.addAll([
          Class(
            (b) => b
              ..annotations.addAll([
                refer('freezed'),
                refer('jsonSerializable'),
              ])
              ..name = className
              ..mixins.addAll([refer('_\$$className')])
              ..fields.addAll([
                for (final prop in generatedProperties) prop.field,
                ...properties.entries.map((entry) {
                  final name = names[entry.key]!;

                  return Field(
                    (b) => b
                      ..static = true
                      ..modifier = FieldModifier.constant
                      ..name = getKey(name)
                      ..type = refer('String')
                      ..assignment = stringCode(entry.key),
                  );
                }),
              ])
              ..constructors.addAll([
                Constructor(
                  (b) => b
                    ..constant = true
                    ..optionalParameters.addAll([
                      for (final prop in generatedProperties) prop.parameter,
                    ]),
                ),
                Constructor(
                  (b) => b
                    ..factory = true
                    ..name = 'fromJson'
                    ..requiredParameters.addAll([
                      Parameter(
                        (b) => b
                          ..name = 'json'
                          ..type = refer('Map<String, dynamic>'),
                      ),
                    ])
                    ..lambda = true
                    ..body = Code('_\$${className}FromJson(json)'),
                ),
              ])
              ..methods.addAll([
                Method(
                  (b) => b
                    ..returns = refer('Map<String, dynamic>')
                    ..name = 'toJson'
                    ..lambda = true
                    ..body = Code('_\$${className}ToJson(this)'),
                ),
              ]),
          ),
          Code(validatorCode),
        ]),
    );
  }

  String _buildValidatorCode(
    MapEntry<String, OpenApiSchemas> model, {
    required String className,
    required bool isComponent,
  }) {
    final rawDoc = isComponent ? context.openApi.rawJson : null;
    final components = rawDoc?['components'];
    final rawSchemas = components is Map ? components['schemas'] : null;
    final rawModelSchema = (rawSchemas is Map && rawSchemas[model.key] is Map)
        ? Map<String, dynamic>.from(rawSchemas[model.key] as Map)
        : (model.value.rawJson ?? model.value.toJson());

    final generated = context.schemaDenormalizer.convertSchema(
      rawModelSchema,
      id: className,
      rootRef: isComponent ? '#/components/schemas/${model.key}' : null,
      mode: SchemaGenerationMode.dartCode,
    );

    final validatorClassName = _uniqueHelperName('${className}Validator');
    final validationExtName = _uniqueHelperName('${className}Validation');
    context.reservedModelNames.addAll([
      Renaming.instance.renameFile(validatorClassName),
      Renaming.instance.renameFile(validationExtName),
    ]);

    final schemaVar = _schemaConstName(className);
    final schemaLiteral = _encodeConstMap(generated.schema, isRoot: true);

    final buffer = StringBuffer()
      ..writeln('const $schemaVar = $schemaLiteral;')
      ..writeln()
      ..writeln('final class $validatorClassName extends JsonValidator {')
      ..writeln('  $validatorClassName._();')
      ..writeln()
      ..writeln('  static final instance = $validatorClassName._();')
      ..writeln()
      ..writeln('  @override')
      ..writeln('  Map<String, dynamic> get rawSchema => $schemaVar;');

    if (generated.fileFields.isNotEmpty) {
      final fields = generated.fileFields.map(dartString).join(', ');
      buffer
        ..writeln()
        ..writeln('  @override')
        ..writeln('  Set<String> get fileFields => const {$fields};');
    }

    buffer
      ..writeln('}')
      ..writeln()
      ..writeln('extension $validationExtName on $className {')
      ..writeln('  List<ValidationError>? validate() {')
      ..writeln(
        '    final result = $validatorClassName.instance.validate(toJson());',
      )
      ..writeln('    return result.isEmpty ? null : result;')
      ..writeln('  }')
      ..writeln('}');

    return buffer.toString();
  }

  String _uniqueHelperName(String base) {
    var candidate = base;
    for (var i = 2; context.componentClassNames.containsValue(candidate); i++) {
      candidate = '$base$i';
    }
    return candidate;
  }

  static String _schemaConstName(String className) {
    final camel = Recase.instance.toCamelCase(className);
    final safe = camel.isEmpty
        ? 'schema'
        : RegExp('^[0-9]').hasMatch(camel)
        ? '\$$camel'
        : camel;
    return '_${safe}Schema';
  }

  static String _encodeConstValue(dynamic value) => switch (value) {
    Map() => _encodeConstMap(value, isRoot: false),
    List() => '[${value.map(_encodeConstValue).join(', ')}]',
    String() => dartString(value),
    num() || bool() || null => '$value',
    _ => dartString('$value'),
  };

  static String _encodeConstMap(
    Map<dynamic, dynamic> map, {
    required bool isRoot,
  }) {
    if (map.isEmpty) return '<String, dynamic>{}';
    final prefix = isRoot ? '<String, dynamic>' : '';
    final entries = map.entries
        .map((e) => '${dartString('${e.key}')}: ${_encodeConstValue(e.value)}')
        .join(', ');
    return '$prefix{$entries}';
  }

  static String? getKey(String name) => '${name}Key_';
}
