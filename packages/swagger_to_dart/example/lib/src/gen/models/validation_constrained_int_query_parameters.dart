/// ValidationConstrainedIntQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "type": "integer",
///             "description": "Integer between 0 and 99",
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
part 'validation_constrained_int_query_parameters.freezed.dart';
part 'validation_constrained_int_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedIntQueryParameters
    with _$ValidationConstrainedIntQueryParameters {
  const ValidationConstrainedIntQueryParameters({required this.value});

  factory ValidationConstrainedIntQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedIntQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedIntQueryParameters.valueKey_)
  final int value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedIntQueryParametersToJson(this);
}
