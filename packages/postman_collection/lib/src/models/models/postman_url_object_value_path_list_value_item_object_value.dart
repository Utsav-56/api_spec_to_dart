/// PostmanUrlObjectValuePathListValueItemObjectValue
///
/// ```json
/// {
///     "properties": {
///         "type": {
///             "type": "string"
///         },
///         "value": {
///             "type": "string"
///         }
///     },
///     "type": "object"
/// }
/// ```
library;

import 'exports.dart';
part 'postman_url_object_value_path_list_value_item_object_value.freezed.dart';
part 'postman_url_object_value_path_list_value_item_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanUrlObjectValuePathListValueItemObjectValue
    with _$PostmanUrlObjectValuePathListValueItemObjectValue {
  const PostmanUrlObjectValuePathListValueItemObjectValue({
    this.type,
    this.value,
  });

  factory PostmanUrlObjectValuePathListValueItemObjectValue.fromJson(
    Map<String, dynamic> json,
  ) => _$PostmanUrlObjectValuePathListValueItemObjectValueFromJson(json);

  /// type
  @JsonKey(name: PostmanUrlObjectValuePathListValueItemObjectValue.typeKey_)
  final String? type;

  /// value
  @JsonKey(name: PostmanUrlObjectValuePathListValueItemObjectValue.valueKey_)
  final String? value;

  static const String typeKey_ = 'type';

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$PostmanUrlObjectValuePathListValueItemObjectValueToJson(this);
}
