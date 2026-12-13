/// AdvancedSpecialEnumQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "level": {
///             "$ref": "#/components/schemas/UserLevel",
///             "default": "basic"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_special_enum_query_parameters.freezed.dart';
part 'advanced_special_enum_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialEnumQueryParameters
    with _$AdvancedSpecialEnumQueryParameters {
  const AdvancedSpecialEnumQueryParameters({this.level = UserLevel.basic});

  factory AdvancedSpecialEnumQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialEnumQueryParametersFromJson(json);

  /// level
  @JsonKey(name: AdvancedSpecialEnumQueryParameters.levelKey_)
  final UserLevel level;

  static const String levelKey_ = 'level';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialEnumQueryParametersToJson(this);
}
