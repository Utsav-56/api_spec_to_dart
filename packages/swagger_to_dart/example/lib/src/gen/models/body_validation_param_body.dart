/// Body_validation-param_body
///
/// ```json
/// {
///     "properties": {
///         "data": {
///             "type": "object",
///             "description": "Arbitrary data object",
///             "title": "Data",
///             "additionalProperties": true
///         },
///         "importance": {
///             "type": "integer",
///             "description": "Importance level from 0-10",
///             "title": "Importance"
///         }
///     },
///     "type": "object",
///     "required": [
///         "data",
///         "importance"
///     ],
///     "title": "Body_validation-param_body"
/// }
/// ```
library;

import 'exports.dart';
part 'body_validation_param_body.freezed.dart';
part 'body_validation_param_body.g.dart';

@freezed
@jsonSerializable
class BodyValidationParamBody with _$BodyValidationParamBody {
  const BodyValidationParamBody({required this.data, required this.importance});

  factory BodyValidationParamBody.fromJson(Map<String, dynamic> json) =>
      _$BodyValidationParamBodyFromJson(json);

  /// data
  @JsonKey(name: BodyValidationParamBody.dataKey_)
  final Map<String, dynamic> data;

  /// importance
  @JsonKey(name: BodyValidationParamBody.importanceKey_)
  final int importance;

  static const String dataKey_ = 'data';

  static const String importanceKey_ = 'importance';

  Map<String, dynamic> toJson() => _$BodyValidationParamBodyToJson(this);
}
