/// BasicBasicBooleanQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "flag": {
///             "type": "boolean",
///             "default": false,
///             "title": "Flag"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'basic_basic_boolean_query_parameters.freezed.dart';
part 'basic_basic_boolean_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicBasicBooleanQueryParameters with _$BasicBasicBooleanQueryParameters {
  const BasicBasicBooleanQueryParameters({this.flag = false});

  factory BasicBasicBooleanQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicBasicBooleanQueryParametersFromJson(json);

  /// flag
  @JsonKey(name: BasicBasicBooleanQueryParameters.flagKey_)
  final bool flag;

  static const String flagKey_ = 'flag';

  Map<String, dynamic> toJson() =>
      _$BasicBasicBooleanQueryParametersToJson(this);
}
