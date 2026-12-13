/// ValidationConstrainedFloatQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "type": "number",
///             "description": "Float between 0.0 and 1.0",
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
part 'validation_constrained_float_query_parameters.freezed.dart';
part 'validation_constrained_float_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedFloatQueryParameters
    with _$ValidationConstrainedFloatQueryParameters {
  const ValidationConstrainedFloatQueryParameters({required this.value});

  factory ValidationConstrainedFloatQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedFloatQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedFloatQueryParameters.valueKey_)
  final double value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedFloatQueryParametersToJson(this);
}
