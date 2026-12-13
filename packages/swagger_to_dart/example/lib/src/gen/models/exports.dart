import 'package:json_schema/json_schema.dart';
export 'package:flutter/material.dart';

export 'dart:typed_data';

export 'models.dart';

export 'package:dio/dio.dart';
export 'package:freezed_annotation/freezed_annotation.dart';
export 'package:json_schema/json_schema.dart' show ValidationError;

export 'json_converter.dart';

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
