/// PostmanQueryParam
///
/// ```json
/// {
///     "properties": {
///         "key": {
///             "type": "string",
///             "nullable": true
///         },
///         "value": {
///             "type": "string",
///             "nullable": true
///         },
///         "disabled": {
///             "type": "boolean",
///             "description": "If set to true, the current query parameter will not be sent with the request.",
///             "default": false
///         },
///         "description": {
///             "$ref": "#/components/schemas/description"
///         }
///     },
///     "type": "object",
///     "title": "QueryParam"
/// }
/// ```
library;

import 'exports.dart';
part 'postman_query_param.freezed.dart';
part 'postman_query_param.g.dart';

@freezed
@jsonSerializable
class PostmanQueryParam with _$PostmanQueryParam {
  const PostmanQueryParam({
    this.key,
    this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanQueryParam.fromJson(Map<String, dynamic> json) =>
      _$PostmanQueryParamFromJson(json);

  /// key
  @JsonKey(name: PostmanQueryParam.keyKey_)
  final String? key;

  /// value
  @JsonKey(name: PostmanQueryParam.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanQueryParam.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanQueryParam.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanQueryParamToJson(this);
}
