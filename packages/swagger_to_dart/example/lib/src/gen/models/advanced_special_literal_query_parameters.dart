/// AdvancedSpecialLiteralQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "mode": {
///             "enum": [
///                 "light",
///                 "dark",
///                 "system"
///             ],
///             "type": "string",
///             "default": "system",
///             "title": "Mode"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_special_literal_query_parameters.freezed.dart';
part 'advanced_special_literal_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialLiteralQueryParameters
    with _$AdvancedSpecialLiteralQueryParameters {
  const AdvancedSpecialLiteralQueryParameters({this.mode = Mode.system});

  factory AdvancedSpecialLiteralQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialLiteralQueryParametersFromJson(json);

  /// mode
  @JsonKey(name: AdvancedSpecialLiteralQueryParameters.modeKey_)
  final Mode mode;

  static const String modeKey_ = 'mode';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialLiteralQueryParametersToJson(this);
}
