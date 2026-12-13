import 'package:json_schema/json_schema.dart';
import 'package:openapi_to_json_schema/openapi_to_json_schema.dart';
import 'package:test/test.dart';

void main() {
  group('SchemaGenerationMode.normal', () {
    test('denormalizes refs and preserves metadata and binary formats', () {
      final doc = <String, dynamic>{
        'openapi': '3.1.0',
        'components': {
          'schemas': {
            'User': {
              'title': 'User',
              'description': 'A user record',
              'type': 'object',
              'required': ['id'],
              'properties': {
                'id': {
                  'type': 'string',
                  'format': 'uuid',
                  'examples': ['123e4567-e89b-12d3-a456-426614174000'],
                },
                'avatar': {
                  'type': 'string',
                  'format': 'binary',
                  'description': 'Profile image',
                },
              },
            },
            'Envelope': {
              'title': 'Envelope',
              'type': 'object',
              'required': ['user'],
              'properties': {
                'user': {r'$ref': 'User'},
                'page': {
                  'type': 'number',
                  'minimum': 0,
                  'exclusiveMinimum': true,
                  'x-custom': 'dropped',
                },
              },
            },
          },
        },
      };

      final denormalizer = OpenApiSchemaDenormalizer(doc);
      final result = denormalizer.convertComponent(
        'Envelope',
        mode: SchemaGenerationMode.normal,
      );

      expect(result.fileFields, isEmpty);
      expect(
        result.schema[r'$schema'],
        'http://json-schema.org/draft-07/schema#',
      );
      expect(result.schema[r'$id'], 'Envelope');
      expect(result.schema['title'], 'Envelope');

      final props = result.schema['properties'] as Map<String, dynamic>;
      final user = props['user'] as Map<String, dynamic>;
      expect(user['title'], 'User');
      expect(user['description'], 'A user record');

      final userProps = user['properties'] as Map<String, dynamic>;
      expect((userProps['id'] as Map)['examples'], [
        '123e4567-e89b-12d3-a456-426614174000',
      ]);
      expect((userProps['avatar'] as Map)['format'], 'binary');
      expect((userProps['avatar'] as Map)['type'], 'string');

      final page = props['page'] as Map<String, dynamic>;
      expect(page['exclusiveMinimum'], 0);
      expect(page.containsKey('minimum'), isFalse);
      expect(page.containsKey('x-custom'), isFalse);
    });

    test(r'converts OpenAPI 3.0 nullable and 3.1 prefixItems and $defs', () {
      final doc = <String, dynamic>{
        'openapi': '3.0.3',
        'components': {
          'schemas': {
            'Box': {
              'type': 'object',
              r'$defs': {
                'Tag': {'type': 'string'},
              },
              'properties': {
                'name': {'type': 'string', 'nullable': true},
                'tuple': {
                  'type': 'array',
                  'prefixItems': [
                    {'type': 'integer'},
                    {'type': 'string'},
                  ],
                  'items': false,
                },
                'tag': {r'$ref': r'#/$defs/Tag'},
              },
            },
          },
        },
      };

      final result = OpenApiSchemaDenormalizer(
        doc,
      ).convertComponent('Box', mode: SchemaGenerationMode.normal);

      final props = result.schema['properties'] as Map<String, dynamic>;
      expect((props['name'] as Map)['type'], ['string', 'null']);
      final tuple = props['tuple'] as Map<String, dynamic>;
      expect(tuple['items'], [
        {'type': 'integer'},
        {'type': 'string'},
      ]);
      expect(tuple['additionalItems'], isFalse);
      expect((result.schema['definitions'] as Map).containsKey('Tag'), isTrue);
      expect((props['tag'] as Map)[r'$ref'], '#/definitions/Tag');
    });

    test('handles direct self-cycles, allOf cycles, and non-root cycles', () {
      final doc = <String, dynamic>{
        'openapi': '3.1.0',
        'components': {
          'schemas': {
            'Node': {
              'type': 'object',
              'properties': {
                'value': {'type': 'string'},
                'children': {
                  'type': 'array',
                  'items': {r'$ref': '#/components/schemas/Node'},
                },
              },
            },
            'CycleA': {
              'allOf': [
                {r'$ref': '#/components/schemas/CycleB'},
                {
                  'properties': {
                    'a': {'type': 'string'},
                  },
                },
              ],
            },
            'CycleB': {
              'allOf': [
                {r'$ref': '#/components/schemas/CycleA'},
                {
                  'properties': {
                    'b': {'type': 'string'},
                  },
                },
              ],
            },
            'Root': {
              'type': 'object',
              'properties': {
                'tree': {r'$ref': '#/components/schemas/Node'},
              },
            },
          },
        },
      };

      final denormalizer = OpenApiSchemaDenormalizer(doc);

      final node = denormalizer.convertComponent('Node');
      expect(node.cyclicWarnings, contains('#/components/schemas/Node'));
      final nodeSchema = JsonSchema.create(
        node.schema,
        schemaVersion: SchemaVersion.draft7,
      );
      expect(
        nodeSchema.validate({
          'value': 'root',
          'children': [
            {'value': 'leaf'},
          ],
        }).isValid,
        isTrue,
      );

      final cycleA = denormalizer.convertComponent('CycleA');
      final cycleSchema = JsonSchema.create(
        cycleA.schema,
        schemaVersion: SchemaVersion.draft7,
      );
      expect(cycleSchema.validate({'a': 'x', 'b': 'y'}).isValid, isTrue);
      expect(cycleSchema.validate({'a': 123, 'b': 'y'}).isValid, isFalse);

      final root = denormalizer.convertComponent('Root');
      expect((root.schema['definitions'] as Map).containsKey('Node'), isTrue);
      final rootSchema = JsonSchema.create(
        root.schema,
        schemaVersion: SchemaVersion.draft7,
      );
      expect(
        rootSchema.validate({
          'tree': {
            'value': 'a',
            'children': [
              {'value': 'b'},
            ],
          },
        }).isValid,
        isTrue,
      );
    });

    test(
      'pins discriminator tags on oneOf variants so Draft 7 oneOf matches once',
      () {
        final doc = <String, dynamic>{
          'openapi': '3.1.0',
          'components': {
            'schemas': {
              'Dog': {
                'type': 'object',
                'required': ['pet_type', 'name'],
                'properties': {
                  'pet_type': {'type': 'string'},
                  'name': {'type': 'string'},
                  'bark': {'type': 'boolean'},
                },
              },
              'Cat': {
                'type': 'object',
                'required': ['pet_type', 'name'],
                'properties': {
                  'pet_type': {'type': 'string'},
                  'name': {'type': 'string'},
                  'lives': {'type': 'integer'},
                },
              },
              'Animal': {
                'oneOf': [
                  {r'$ref': '#/components/schemas/Dog'},
                  {r'$ref': '#/components/schemas/Cat'},
                ],
                'discriminator': {
                  'propertyName': 'pet_type',
                  'mapping': {
                    'dog': '#/components/schemas/Dog',
                    'cat': '#/components/schemas/Cat',
                  },
                },
              },
            },
          },
        };

        final animal = OpenApiSchemaDenormalizer(
          doc,
        ).convertComponent('Animal');
        final schema = JsonSchema.create(
          animal.schema,
          schemaVersion: SchemaVersion.draft7,
        );

        expect(
          schema.validate({
            'pet_type': 'dog',
            'name': 'Rex',
            'bark': true,
          }).isValid,
          isTrue,
        );
        expect(
          schema.validate({
            'pet_type': 'cat',
            'name': 'Tom',
            'lives': 9,
          }).isValid,
          isTrue,
        );
        expect(
          schema.validate({'pet_type': 'parrot', 'name': 'Polly'}).isValid,
          isFalse,
        );
      },
    );
  });

  group('SchemaGenerationMode.dartCode', () {
    test(
      'rewrites binary fields to boolean / nullable boolean and records fileFields',
      () {
        final doc = <String, dynamic>{
          'openapi': '3.1.0',
          'components': {
            'schemas': {
              'Upload': {
                'title': 'Upload',
                'description': 'Upload payload',
                'type': 'object',
                'required': ['file', 'gallery'],
                'properties': {
                  'file': {
                    'type': 'string',
                    'format': 'binary',
                    'description': 'Primary file',
                  },
                  'gallery': {
                    'type': 'array',
                    'items': {'type': 'string', 'format': 'binary'},
                  },
                  'avatar': {'type': 'string', 'format': 'binary'},
                  'optionalFile': {
                    'anyOf': [
                      {'type': 'string', 'format': 'binary'},
                      {'type': 'null'},
                    ],
                  },
                  'mixed': {
                    'anyOf': [
                      {'type': 'integer'},
                      {'type': 'string', 'format': 'binary'},
                      {'type': 'string'},
                    ],
                  },
                  'caption': {
                    'type': 'string',
                    'minLength': 2,
                    'examples': ['hello'],
                  },
                },
              },
            },
          },
        };

        final result = OpenApiSchemaDenormalizer(
          doc,
        ).convertComponent('Upload', mode: SchemaGenerationMode.dartCode);

        expect(
          result.fileFields,
          unorderedEquals({'file', 'gallery', 'avatar', 'optionalFile'}),
        );
        expect(result.schema['required'], ['file', 'gallery']);
        expect(result.schema.containsKey('title'), isFalse);
        expect(result.schema.containsKey('description'), isFalse);

        final props = result.schema['properties'] as Map<String, dynamic>;
        expect(props['file'], {'type': 'boolean'});
        expect(props['gallery'], {'type': 'boolean'});
        expect(props['avatar'], {
          'type': ['boolean', 'null'],
        });
        expect(props['optionalFile'], {
          'type': ['boolean', 'null'],
        });
        expect(props['caption'], {
          'type': ['string', 'null'],
          'minLength': 2,
        });

        final compiled = JsonSchema.create(
          result.schema,
          schemaVersion: SchemaVersion.draft7,
        );
        expect(
          compiled.validate({
            'file': true,
            'gallery': true,
            'avatar': null,
            'optionalFile': null,
            'caption': null,
          }).isValid,
          isTrue,
        );
        expect(compiled.validate({'gallery': true}).isValid, isFalse);
        expect(
          compiled.validate({
            'file': true,
            'gallery': true,
            'caption': 'a',
          }).isValid,
          isFalse,
        );
      },
    );

    test(
      'strips title, description, examples recursively and handles non-URI ids',
      () {
        final doc = <String, dynamic>{
          'openapi': '3.1.0',
          'components': {
            'schemas': {
              'BaseResponse[User]': {
                'title': 'BaseResponse[User]',
                'description': 'Wrapper',
                'type': 'object',
                'required': ['page'],
                'properties': {
                  'page': {
                    'title': 'Page',
                    'description': 'Page number',
                    'examples': [1, 2],
                    'type': 'integer',
                    'minimum': 1,
                  },
                  'kind': {'type': 'string', 'const': 'text'},
                },
              },
            },
          },
        };

        final result = OpenApiSchemaDenormalizer(doc).convertComponent(
          'BaseResponse[User]',
          mode: SchemaGenerationMode.dartCode,
        );

        expect(result.schema.containsKey('title'), isFalse);
        expect(result.schema.containsKey('description'), isFalse);
        final props = result.schema['properties'] as Map<String, dynamic>;
        final page = props['page'] as Map<String, dynamic>;
        expect(page.containsKey('title'), isFalse);
        expect(page.containsKey('description'), isFalse);
        expect(page.containsKey('examples'), isFalse);
        expect(page['minimum'], 1);

        // Non-required const property becomes nullable enum so null from toJson() validates.
        final compiled = JsonSchema.create(
          result.schema,
          schemaVersion: SchemaVersion.draft7,
        );
        expect(compiled.validate({'page': 1, 'kind': null}).isValid, isTrue);
        expect(compiled.validate({'page': 1, 'kind': 'text'}).isValid, isTrue);
        expect(
          compiled.validate({'page': 1, 'kind': 'other'}).isValid,
          isFalse,
        );
        expect(compiled.validate({'page': 0, 'kind': null}).isValid, isFalse);
      },
    );
  });
}
