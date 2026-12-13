import 'package:test/test.dart';

import '../support/fixtures.dart';

Map<String, dynamic> _spec(Map<String, dynamic> schemas) => {
  'openapi': '3.1.0',
  'info': {'title': 'Model validation', 'version': '1.0.0'},
  'paths': <String, dynamic>{},
  'components': {'schemas': schemas},
};

void main() {
  test(
    'exports.dart includes JsonValidator base class and ValidationError export',
    () {
      final result = renderSpec(_spec({}));
      expect(result.errors, isEmpty);

      final exports = result.files['models/exports.dart']!;
      expect(
        exports,
        contains("import 'package:json_schema/json_schema.dart';"),
      );
      expect(
        exports,
        contains(
          "export 'package:json_schema/json_schema.dart' show ValidationError;",
        ),
      );
      expect(exports, contains('abstract base class JsonValidator'));
      expect(exports, contains('_validateUuid'));
      expect(exports, contains('CustomFormats'));
      expect(exports, contains('Set<String> get fileFields => const {};'));
    },
  );

  test(
    'regular models omit JSON doc comments and emit schema, validator, and extension',
    () {
      final result = renderSpec(
        _spec({
          'PaginationMeta': {
            'title': 'PaginationMeta',
            'description': 'Pagination metadata',
            'type': 'object',
            'required': [
              'page',
              'limit',
              'totalPages',
              'totalItems',
              'hasPreviousPage',
              'hasNextPage',
            ],
            'properties': {
              'page': {
                'default': 1,
                'minimum': 0,
                'type': 'number',
                'description': 'Current page',
              },
              'limit': {'default': 20, 'minimum': 0, 'type': 'number'},
              'totalPages': {'default': 1, 'type': 'number'},
              'totalItems': {'type': 'number'},
              'hasPreviousPage': {
                'examples': [true, false],
                'type': 'boolean',
              },
              'hasNextPage': {
                'examples': [true, false],
                'type': 'boolean',
              },
            },
          },
        }),
      );

      expect(result.errors, isEmpty);
      final code = result.files['models/pagination_meta.dart']!;

      // Library-level JSON schema doc comment is removed.
      expect(code, isNot(contains('```json')));
      expect(code, isNot(contains('/// PaginationMeta')));

      // lowerCamelCase const schema with escaped $ keys and stripped metadata.
      expect(
        code,
        contains('const _paginationMetaSchema = <String, dynamic>{'),
      );
      expect(
        code,
        contains(r"'\$schema': 'http://json-schema.org/draft-07/schema#'"),
      );
      expect(code, contains(r"'\$id': 'PaginationMeta'"));
      expect(code, contains("'minimum': 0"));
      expect(code, isNot(contains("'title'")));
      expect(code, isNot(contains("'description'")));
      expect(code, isNot(contains("'examples'")));

      // Validator class (no fileFields override when empty) + extension.
      expect(
        code,
        contains('final class PaginationMetaValidator extends JsonValidator {'),
      );
      expect(code, contains('PaginationMetaValidator._();'));
      expect(
        code,
        contains('static final instance = PaginationMetaValidator._();'),
      );
      expect(
        code,
        contains(
          'Map<String, dynamic> get rawSchema => _paginationMetaSchema;',
        ),
      );
      expect(code, isNot(contains('Set<String> get fileFields')));
      expect(
        code,
        contains('extension PaginationMetaValidation on PaginationMeta {'),
      );
      expect(code, contains('List<ValidationError>? validate() {'));
      expect(
        code,
        contains(
          'final result = PaginationMetaValidator.instance.validate(toJson());',
        ),
      );
      expect(code, contains('return result.isEmpty ? null : result;'));
    },
  );

  test(
    'models with binary fields rewrite them to boolean and override fileFields',
    () {
      final result = renderSpec(
        _spec({
          'UploadBody': {
            'type': 'object',
            'required': ['file'],
            'properties': {
              'file': {'type': 'string', 'format': 'binary'},
              'avatar': {'type': 'string', 'format': 'binary'},
              'note': {'type': 'string'},
            },
          },
        }),
      );

      expect(result.errors, isEmpty);
      final code = result.files['models/upload_body.dart']!;

      expect(code, contains('const _uploadBodySchema = <String, dynamic>{'));
      expect(code, contains("'file': {'type': 'boolean'}"));
      expect(
        code,
        contains(
          "'avatar': {\n"
          "      'type': ['boolean', 'null'],\n"
          '    }',
        ),
      );
      expect(
        code,
        contains("Set<String> get fileFields => const {'file', 'avatar'};"),
      );
    },
  );

  test(
    'a schema named ValidationError is suffixed to avoid clashing with json_schema',
    () {
      final result = renderSpec(
        _spec({
          'ValidationError': {
            'type': 'object',
            'required': ['msg'],
            'properties': {
              'msg': {'type': 'string'},
            },
          },
        }),
      );

      expect(result.errors, isEmpty);
      expect(result.files, contains('models/validation_error2.dart'));
      expect(
        result.files['models/validation_error2.dart'],
        contains('class ValidationError2 with _\$ValidationError2'),
      );
    },
  );
}
