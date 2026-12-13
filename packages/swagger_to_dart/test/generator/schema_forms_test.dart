import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

import '../support/fixtures.dart';

void main() {
  late Map<String, String> files;

  setUpAll(() {
    final spec =
        jsonDecode(
              File(
                'test/fixtures/allof_and_31/openapi.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    final result = renderSpec(spec);
    expect(result.errors, isEmpty);
    files = result.files;
  });

  test('allOf merges the properties and required lists of its parts', () {
    final pet = files['models/pet.dart']!;
    expect(
      pet,
      allOf(contains('required this.id,'), contains('final int id;')),
    );
    expect(
      pet,
      allOf(contains('required this.name,'), contains('final String name;')),
    );
  });

  test('a single-entry allOf is the referenced type', () {
    expect(files['models/pet.dart'], contains('final Owner? owner;'));
  });

  test('OpenAPI 3.1 type arrays with "null" are nullable types', () {
    final owner = files['models/owner.dart']!;
    expect(owner, contains('final String? nickname;'));
    expect(owner, contains('final OwnerLevel? level;'));
    expect(
      files['models/owner_level.dart'],
      allOf(contains('low,'), isNot(contains("JsonValue('null')"))),
    );
  });

  test('additionalProperties types map values', () {
    expect(
      files['models/owner.dart'],
      contains('final Map<String, int>? counts;'),
    );
  });

  test('schemas without type and self-references generate', () {
    expect(files['models/no_type.dart'], contains('final String? a;'));
    expect(files['models/node.dart'], contains('final List<Node>? children;'));
  });

  test('allOf cycles terminate', () {
    expect(
      files['models/cycle_a.dart'],
      allOf(contains('final String? a;'), contains('final String? b;')),
    );
  });

  test('a component allOf with one \$ref keeps the referenced properties', () {
    expect(
      files['models/dog.dart'],
      allOf(
        contains('required this.name,'),
        contains('final String name;'),
        contains('final bool? bark;'),
      ),
    );
    expect(
      files['models/alias.dart'],
      allOf(contains('required this.id'), contains('final int id;')),
    );
  });
}
