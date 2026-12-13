/// PostmanFormParameterFileValue
///
/// ```json
/// {
///     "properties": {
///         "key": {
///             "type": "string"
///         },
///         "src": {
///             "oneOf": [
///                 {
///                     "type": "array"
///                 },
///                 {
///                     "type": "string"
///                 }
///             ],
///             "nullable": true
///         },
///         "disabled": {
///             "type": "boolean",
///             "description": "When set to true, prevents this form data entity from being sent.",
///             "default": false
///         },
///         "type": {
///             "type": "string",
///             "const": "file"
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
part 'postman_form_parameter_file_value.freezed.dart';
part 'postman_form_parameter_file_value.g.dart';

@freezed
@jsonSerializable
class PostmanFormParameterFileValue with _$PostmanFormParameterFileValue {
  const PostmanFormParameterFileValue({
    required this.key,
    this.src,
    this.disabled = false,
    this.type,
    this.contentType,
    this.description,
  });

  factory PostmanFormParameterFileValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanFormParameterFileValueFromJson(json);

  /// key
  @JsonKey(name: PostmanFormParameterFileValue.keyKey_)
  final String key;

  /// src
  @JsonKey(name: PostmanFormParameterFileValue.srcKey_)
  final PostmanFormParameterFileValueSrc? src;

  /// disabled
  @JsonKey(name: PostmanFormParameterFileValue.disabledKey_)
  final bool disabled;

  /// type
  @JsonKey(name: PostmanFormParameterFileValue.typeKey_)
  final String? type;

  /// contentType
  @JsonKey(name: PostmanFormParameterFileValue.contentTypeKey_)
  final String? contentType;

  /// description
  @JsonKey(name: PostmanFormParameterFileValue.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String srcKey_ = 'src';

  static const String disabledKey_ = 'disabled';

  static const String typeKey_ = 'type';

  static const String contentTypeKey_ = 'contentType';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanFormParameterFileValueToJson(this);
}
