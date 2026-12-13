/// CategoryResponse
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
///     "title": "CategoryResponse"
/// }
/// ```
library;

import 'exports.dart';
part 'category_response.freezed.dart';
part 'category_response.g.dart';

@freezed
@jsonSerializable
class CategoryResponse with _$CategoryResponse {
  const CategoryResponse({required this.id, required this.name});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  /// id
  @JsonKey(name: CategoryResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: CategoryResponse.nameKey_)
  final String name;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}
