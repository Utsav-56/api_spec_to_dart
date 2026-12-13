/// AdvancedUnionSimpleQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "anyOf": [
///                 {
///                     "type": "integer"
///                 },
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "boolean"
///                 }
///             ],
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
part 'advanced_union_simple_query_parameters.freezed.dart';
part 'advanced_union_simple_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionSimpleQueryParameters
    with _$AdvancedUnionSimpleQueryParameters {
  const AdvancedUnionSimpleQueryParameters({required this.value});

  factory AdvancedUnionSimpleQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionSimpleQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionSimpleQueryParameters.valueKey_)
  final dynamic value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionSimpleQueryParametersToJson(this);
}
