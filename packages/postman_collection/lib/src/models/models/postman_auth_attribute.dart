/// auth-attribute
///
/// ```json
/// {
///     "properties": {
///         "key": {
///             "type": "string"
///         },
///         "value": {},
///         "type": {
///             "type": "string"
///         }
///     },
///     "type": "object",
///     "required": [
///         "key"
///     ],
///     "description": "Represents an attribute for any authorization method provided by Postman. For example `username` and `password` are set as auth attributes for Basic Authentication method."
/// }
/// ```
library;

import 'exports.dart';
part 'postman_auth_attribute.freezed.dart';
part 'postman_auth_attribute.g.dart';

@freezed
@jsonSerializable
class PostmanAuthAttribute with _$PostmanAuthAttribute {
  const PostmanAuthAttribute({required this.key, this.value, this.type});

  factory PostmanAuthAttribute.fromJson(Map<String, dynamic> json) =>
      _$PostmanAuthAttributeFromJson(json);

  /// key
  @JsonKey(name: PostmanAuthAttribute.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanAuthAttribute.valueKey_)
  final dynamic value;

  /// type
  @JsonKey(name: PostmanAuthAttribute.typeKey_)
  final String? type;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String typeKey_ = 'type';

  Map<String, dynamic> toJson() => _$PostmanAuthAttributeToJson(this);
}
