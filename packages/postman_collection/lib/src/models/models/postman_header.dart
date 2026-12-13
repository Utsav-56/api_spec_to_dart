/// header
///
/// ```json
/// {
///     "properties": {
///         "key": {
///             "type": "string",
///             "description": "This holds the LHS of the HTTP Header, e.g ``Content-Type`` or ``X-Custom-Header``"
///         },
///         "value": {
///             "type": "string",
///             "description": "The value (or the RHS) of the Header is stored in this field."
///         },
///         "disabled": {
///             "type": "boolean",
///             "description": "If set to true, the current header will not be sent with requests.",
///             "default": false
///         },
///         "description": {
///             "$ref": "#/components/schemas/description"
///         }
///     },
///     "type": "object",
///     "required": [
///         "key",
///         "value"
///     ],
///     "description": "Represents a single HTTP Header"
/// }
/// ```
library;

import 'exports.dart';
part 'postman_header.freezed.dart';
part 'postman_header.g.dart';

@freezed
@jsonSerializable
class PostmanHeader with _$PostmanHeader {
  const PostmanHeader({
    required this.key,
    required this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanHeader.fromJson(Map<String, dynamic> json) =>
      _$PostmanHeaderFromJson(json);

  /// key
  @JsonKey(name: PostmanHeader.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanHeader.valueKey_)
  final String value;

  /// disabled
  @JsonKey(name: PostmanHeader.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanHeader.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanHeaderToJson(this);
}
