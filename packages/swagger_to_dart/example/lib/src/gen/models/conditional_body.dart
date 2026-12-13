/// ConditionalBody
///
/// ```json
/// {
///     "properties": {
///         "item_id": {
///             "anyOf": [
///                 {
///                     "type": "integer"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Item ID (if provided)",
///             "title": "Item Id"
///         },
///         "item_name": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Item name (if provided)",
///             "title": "Item Name"
///         }
///     },
///     "type": "object",
///     "title": "ConditionalBody"
/// }
/// ```
library;

import 'exports.dart';
part 'conditional_body.freezed.dart';
part 'conditional_body.g.dart';

@freezed
@jsonSerializable
class ConditionalBody with _$ConditionalBody {
  const ConditionalBody({this.itemId, this.itemName});

  factory ConditionalBody.fromJson(Map<String, dynamic> json) =>
      _$ConditionalBodyFromJson(json);

  /// itemId
  @JsonKey(name: ConditionalBody.itemIdKey_)
  final int? itemId;

  /// itemName
  @JsonKey(name: ConditionalBody.itemNameKey_)
  final String? itemName;

  static const String itemIdKey_ = 'item_id';

  static const String itemNameKey_ = 'item_name';

  Map<String, dynamic> toJson() => _$ConditionalBodyToJson(this);
}
