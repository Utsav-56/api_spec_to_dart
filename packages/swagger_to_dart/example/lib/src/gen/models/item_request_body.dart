/// ItemRequestBody
///
/// ```json
/// {
///     "properties": {
///         "name": {
///             "type": "string",
///             "title": "Name"
///         },
///         "description": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Description"
///         },
///         "price": {
///             "type": "number",
///             "title": "Price"
///         },
///         "tax": {
///             "anyOf": [
///                 {
///                     "type": "number"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Tax"
///         }
///     },
///     "type": "object",
///     "required": [
///         "name",
///         "description",
///         "price"
///     ],
///     "title": "ItemRequestBody"
/// }
/// ```
library;

import 'exports.dart';
part 'item_request_body.freezed.dart';
part 'item_request_body.g.dart';

@freezed
@jsonSerializable
class ItemRequestBody with _$ItemRequestBody {
  const ItemRequestBody({
    required this.name,
    required this.description,
    required this.price,
    this.tax,
  });

  factory ItemRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ItemRequestBodyFromJson(json);

  /// name
  @JsonKey(name: ItemRequestBody.nameKey_)
  final String name;

  /// description
  @JsonKey(name: ItemRequestBody.descriptionKey_)
  final String? description;

  /// price
  @JsonKey(name: ItemRequestBody.priceKey_)
  final double price;

  /// tax
  @JsonKey(name: ItemRequestBody.taxKey_)
  final double? tax;

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String priceKey_ = 'price';

  static const String taxKey_ = 'tax';

  Map<String, dynamic> toJson() => _$ItemRequestBodyToJson(this);
}
