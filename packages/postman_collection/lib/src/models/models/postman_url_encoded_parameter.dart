/// PostmanUrlEncodedParameter
///
/// ```json
/// {
///     "properties": {
///         "key": {
///             "type": "string"
///         },
///         "value": {
///             "type": "string"
///         },
///         "disabled": {
///             "type": "boolean",
///             "default": false
///         },
///         "description": {
///             "$ref": "#/components/schemas/description"
///         }
///     },
///     "type": "object",
///     "required": [
///         "key"
///     ],
///     "title": "UrlEncodedParameter"
/// }
/// ```
library;

import 'exports.dart';
part 'postman_url_encoded_parameter.freezed.dart';
part 'postman_url_encoded_parameter.g.dart';

@freezed
@jsonSerializable
class PostmanUrlEncodedParameter with _$PostmanUrlEncodedParameter {
  const PostmanUrlEncodedParameter({
    required this.key,
    this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanUrlEncodedParameter.fromJson(Map<String, dynamic> json) =>
      _$PostmanUrlEncodedParameterFromJson(json);

  /// key
  @JsonKey(name: PostmanUrlEncodedParameter.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanUrlEncodedParameter.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanUrlEncodedParameter.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanUrlEncodedParameter.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanUrlEncodedParameterToJson(this);
}
