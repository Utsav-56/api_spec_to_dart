import 'dart:io';

import 'package:code_builder/code_builder.dart';
import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as path;
import 'package:swagger_to_dart/src/config/generation_context.dart';
import 'package:swagger_to_dart/src/generator/base_api_client_generator.dart';
import 'package:swagger_to_dart/src/generator/model/json_serialization_convertor_generator.dart';

/// Every generated file keyed by its path relative to the output directory,
/// plus the files whose source could not be formatted (kept unformatted in
/// [files] so they can be inspected).
typedef RenderResult = ({
  Map<String, String> files,
  Map<String, String> errors,
});

class SwaggerToDartCodeGenerator {
  const SwaggerToDartCodeGenerator(this.context);

  final GenerationContext context;

  /// Builds every library in memory. Pure: no file system access.
  RenderResult render() {
    context.generate();

    final files = <String, String>{};
    final errors = <String, String>{};
    final formatter = DartFormatter(
      languageVersion: DartFormatter.latestLanguageVersion,
    );

    for (final MapEntry(key: filePath, value: library)
        in _libraries().entries) {
      final source = '${_clean(library).accept(DartEmitter.scoped())}';
      try {
        files[filePath] = formatter.format(source);
      } on FormatterException catch (e) {
        files[filePath] = source;
        errors[filePath] = e.message();
      }
    }

    return (files: files, errors: errors);
  }

  /// Writes [render] into [outputDirectory] (default: the configured output
  /// directory), replacing its previous content. Throws after writing when
  /// some files could not be formatted.
  Future<void> write([String? outputDirectory]) async {
    final result = render();
    final dir = Directory(
      outputDirectory ??
          path.join(context.rootDirectory, context.config.outputDirectory),
    );

    if (dir.existsSync()) await dir.delete(recursive: true);

    for (final MapEntry(key: filePath, value: source) in result.files.entries) {
      final file = File(path.join(dir.path, filePath));
      await file.parent.create(recursive: true);
      await file.writeAsString(source, flush: true);
    }

    print(
      'Generated ${context.models.length} models and '
      '${context.apiClients.length} api clients in ${dir.path}',
    );

    if (result.errors.isNotEmpty) {
      throw StateError(
        'Generated code could not be formatted (written unformatted for '
        'inspection):\n${result.errors.entries.map((e) => '  ${e.key}: ${e.value}').join('\n')}',
      );
    }
  }

  Future<void> generate() => write();

  /// Unnamed library (the name only carries the file name internally) with
  /// duplicate directives removed.
  Library _clean(Library library) {
    final seen = <String>{};
    final directives = [
      for (final d in library.directives)
        if (seen.add('${d.type}|${d.url}|${d.as}|${d.show}|${d.hide}')) d,
    ];
    return library.rebuild(
      (b) => b
        ..name = null
        ..directives.replace(directives),
    );
  }

  Map<String, Library> _libraries() {
    final globalImports = [
      for (final import in context.config.imports?.globalImports ?? [])
        Directive.import(import),
    ];

    final hasApiClients = context.apiClients.isNotEmpty;
    final libraries = <String, Library>{
      'gen.dart': Library(
        (b) => b
          ..name = 'gen'
          ..directives.addAll([
            ...globalImports,
            if (hasApiClients) Directive.export('api_client/api_client.dart'),
            Directive.export('models/models.dart'),
          ]),
      ),
    };

    for (final model in context.models) {
      final filename = model.name;
      if (filename == null) throw StateError('Model has no name');
      libraries['models/$filename.dart'] = model;
    }

    libraries['models/models.dart'] = Library(
      (b) => b
        ..name = 'models'
        ..directives.addAll([
          ...globalImports,
          for (final model in context.models)
            Directive.export('${model.name}.dart'),
        ]),
    );

    // dio is only needed for MultipartFile (`format: binary` fields).
    final usesMultipartFile = context.models.any(
      (model) => RegExp(
        r'\bMultipartFile\b',
      ).hasMatch('${model.accept(DartEmitter())}'),
    );

    final (
      library: jsonConverterLibrary,
      directives: jsonConverterDirectives,
    ) = JsonConvertorGenerator(
      context,
    ).build(multipartFile: usesMultipartFile);
    libraries['models/${jsonConverterLibrary.name!}.dart'] =
        jsonConverterLibrary;

    libraries['models/exports.dart'] = Library(
      (b) => b
        ..name = 'exports'
        ..directives.addAll([
          Directive.import('package:json_schema/json_schema.dart'),
          ...globalImports,
          ...jsonConverterDirectives,
          Directive.export('dart:typed_data'),
          Directive.export('models.dart'),
          if (usesMultipartFile) Directive.export('package:dio/dio.dart'),
          Directive.export(
            'package:freezed_annotation/freezed_annotation.dart',
          ),
          Directive.export(
            'package:json_schema/json_schema.dart',
            show: ['ValidationError'],
          ),
          Directive.export('json_converter.dart'),
        ])
        ..body.add(const Code(_jsonValidatorCode)),
    );

    // A spec without operations generates models only.
    if (!hasApiClients) return libraries;

    for (final apiClient in context.apiClients) {
      final filename = apiClient.name;
      if (filename == null) throw StateError('Api client has no name');
      libraries['api_client/$filename.dart'] = apiClient;
    }

    libraries['api_client/exports.dart'] = Library(
      (b) => b
        ..name = 'exports.dart'
        ..directives.addAll([
          ...globalImports,
          Directive.export('dart:typed_data'),
          for (final apiClient in context.apiClients)
            Directive.export('${apiClient.name}.dart'),
        ]),
    );

    final baseApiClientLibrary = BaseApiClientGenerator(context).build();
    final baseApiClientFileName = '${baseApiClientLibrary.name}.dart';
    libraries['api_client/$baseApiClientFileName'] = baseApiClientLibrary;

    libraries['api_client/api_client.dart'] = Library(
      (b) => b
        ..name = 'api_client.dart'
        ..directives.addAll([
          ...globalImports,
          Directive.export('exports.dart'),
          Directive.export(baseApiClientFileName),
        ]),
    );

    return libraries;
  }
}

const _jsonValidatorCode = r'''
final _uuidRegex = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

ValidationContext _validateUuid(ValidationContext context, String value) {
  if (!_uuidRegex.hasMatch(value)) {
    context.addError('Invalid UUID format: "$value"');
  }
  return context;
}

typedef CustomFormats =
    Map<
      String,
      ValidationContext Function(ValidationContext context, String value)
    >;

const CustomFormats _customFormats = {'uuid': _validateUuid};

abstract base class JsonValidator {
  JsonValidator();

  /// Subclasses return a `const` map so it lives in Dart's constant pool.
  Map<String, dynamic> get rawSchema;

  /// Binary/multipart fields converted to boolean from [rawSchema] at validation time.
  Set<String> get fileFields => const {};

  /// Lazily compiled once on first validation call; zero startup cost.
  late final JsonSchema _schema = JsonSchema.create(
    rawSchema,
    schemaVersion: SchemaVersion.draft7,
    customFormats: _customFormats,
  );

  /// Validates any cloned JSON value (object, array, primitive, or null).
  /// Mutates [payload] in place to convert [fileFields] to boolean before schema validation.
  List<ValidationError> validate(Object? payload) {
    if (fileFields.isNotEmpty) _stripFiles(payload);
    return _schema.validate(payload).errors;
  }

  void _stripInMap(Map<dynamic, dynamic> payload) {
    for (final field in fileFields) {
      if (payload[field] != null) {
        payload[field] = true;
      } else {
        payload.remove(field);
      }
    }
  }

  void _stripFiles(Object? payload) {
    if (payload is Map) {
      _stripInMap(payload);
    } else if (payload is List) {
      for (final item in payload) {
        if (item is Map) {
          _stripInMap(item);
        }
      }
    }
  }
}
''';
