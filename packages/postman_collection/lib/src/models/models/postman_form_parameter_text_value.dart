/// PostmanFormParameterTextValue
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
///             "description": "When set to true, prevents this form data entity from being sent.",
///             "default": false
///         },
///         "type": {
///             "type": "string",
///             "const": "text"
///         },
///         "contentType": {
///             "type": "string",
///             "description": "Override Content-Type header of this form data entity."
///         },
///         "description": {
///             "$ref": "#/components/schemas/description"
///         }
///     },
///     "required": [
///         "key"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'postman_form_parameter_text_value.freezed.dart';
part 'postman_form_parameter_text_value.g.dart';

@freezed
@jsonSerializable
class PostmanFormParameterTextValue with _$PostmanFormParameterTextValue {
  const PostmanFormParameterTextValue({
    required this.key,
    this.value,
    this.disabled = false,
    this.type,
    this.contentType,
    this.description,
  });

  factory PostmanFormParameterTextValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanFormParameterTextValueFromJson(json);

  /// key
  @JsonKey(name: PostmanFormParameterTextValue.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanFormParameterTextValue.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanFormParameterTextValue.disabledKey_)
  final bool disabled;

  /// type
  @JsonKey(name: PostmanFormParameterTextValue.typeKey_)
  final String? type;

  /// contentType
  @JsonKey(name: PostmanFormParameterTextValue.contentTypeKey_)
  final String? contentType;

  /// description
  @JsonKey(name: PostmanFormParameterTextValue.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String typeKey_ = 'type';

  static const String contentTypeKey_ = 'contentType';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanFormParameterTextValueToJson(this);
}
