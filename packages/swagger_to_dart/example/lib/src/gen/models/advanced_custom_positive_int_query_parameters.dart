/// AdvancedCustomPositiveIntQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "type": "integer",
///             "title": "Value"
///         },
///         "value2": {
///             "type": "integer",
///             "title": "Value2"
///         }
///     },
///     "type": "object",
///     "required": [
///         "value",
///         "value2"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_custom_positive_int_query_parameters.freezed.dart';
part 'advanced_custom_positive_int_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCustomPositiveIntQueryParameters
    with _$AdvancedCustomPositiveIntQueryParameters {
  const AdvancedCustomPositiveIntQueryParameters({
    required this.value,
    required this.value2,
  });

  factory AdvancedCustomPositiveIntQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCustomPositiveIntQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedCustomPositiveIntQueryParameters.valueKey_)
  final int value;

  /// value2
  @JsonKey(name: AdvancedCustomPositiveIntQueryParameters.value2Key_)
  final int value2;

  static const String valueKey_ = 'value';

  static const String value2Key_ = 'value2';

  Map<String, dynamic> toJson() =>
      _$AdvancedCustomPositiveIntQueryParametersToJson(this);
}
