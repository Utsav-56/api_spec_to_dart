/// ValidationConstrainedStringQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "type": "string",
///             "maxLength": 50,
///             "minLength": 3,
///             "description": "String between 3-50 chars, alphanumeric with hyphens and underscores",
///             "pattern": "^[a-zA-Z0-9_-]+$",
///             "title": "Value"
///         }
///     },
///     "type": "object",
///     "required": [
///         "value"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'validation_constrained_string_query_parameters.freezed.dart';
part 'validation_constrained_string_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedStringQueryParameters
    with _$ValidationConstrainedStringQueryParameters {
  const ValidationConstrainedStringQueryParameters({required this.value});

  factory ValidationConstrainedStringQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedStringQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedStringQueryParameters.valueKey_)
  final String value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedStringQueryParametersToJson(this);
}
