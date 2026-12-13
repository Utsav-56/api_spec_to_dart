/// AdvancedUnionOptionalQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "value": {
///             "anyOf": [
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
part 'advanced_union_optional_query_parameters.freezed.dart';
part 'advanced_union_optional_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionOptionalQueryParameters
    with _$AdvancedUnionOptionalQueryParameters {
  const AdvancedUnionOptionalQueryParameters({this.value});

  factory AdvancedUnionOptionalQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionOptionalQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionOptionalQueryParameters.valueKey_)
  final String? value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionOptionalQueryParametersToJson(this);
}
