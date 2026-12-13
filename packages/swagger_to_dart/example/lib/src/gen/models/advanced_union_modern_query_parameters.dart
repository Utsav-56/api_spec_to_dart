/// AdvancedUnionModernQueryParameters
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
///                     "type": "null"
///                 }
///             ],
///             "title": "Value"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_union_modern_query_parameters.freezed.dart';
part 'advanced_union_modern_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionModernQueryParameters
    with _$AdvancedUnionModernQueryParameters {
  const AdvancedUnionModernQueryParameters({this.value});

  factory AdvancedUnionModernQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionModernQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionModernQueryParameters.valueKey_)
  final dynamic value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionModernQueryParametersToJson(this);
}
