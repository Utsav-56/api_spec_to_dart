/// ItemResponse-Input
///
/// ```json
/// {
///     "properties": {
///         "id": {
///             "type": "integer",
///             "title": "Id"
///         },
///         "name": {
///             "type": "string",
///             "title": "Name"
///         }
///     },
///     "type": "object",
///     "required": [
///         "id",
///         "name"
///     ],
///     "title": "ItemResponse"
/// }
/// ```
library;

import 'exports.dart';
part 'item_response.freezed.dart';
part 'item_response.g.dart';

@freezed
@jsonSerializable
class ItemResponse with _$ItemResponse {
  const ItemResponse({required this.id, required this.name});

  factory ItemResponse.fromJson(Map<String, dynamic> json) =>
      _$ItemResponseFromJson(json);

  /// id
  @JsonKey(name: ItemResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: ItemResponse.nameKey_)
  final String name;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$ItemResponseToJson(this);
}
