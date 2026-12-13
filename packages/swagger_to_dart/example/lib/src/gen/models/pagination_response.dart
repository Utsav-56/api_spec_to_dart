/// PaginationResponse_CategoryResponse_
///
/// ```json
/// {
///     "properties": {
///         "items": {
///             "type": "array",
///             "items": {
///                 "$ref": "#/components/schemas/CategoryResponse"
///             },
///             "title": "Items"
///         },
///         "total": {
///             "type": "integer",
///             "title": "Total"
///         },
///         "page": {
///             "type": "integer",
///             "title": "Page"
///         },
///         "per_page": {
///             "type": "integer",
///             "title": "Per Page"
///         },
///         "total_pages": {
///             "type": "integer",
///             "title": "Total Pages"
///         }
///     },
///     "type": "object",
///     "required": [
///         "items",
///         "total",
///         "page",
///         "per_page",
///         "total_pages"
///     ],
///     "title": "PaginationResponse[CategoryResponse]"
/// }
/// ```
library;

import 'exports.dart';
part 'pagination_response.freezed.dart';
part 'pagination_response.g.dart';

@Freezed(genericArgumentFactories: true)
@JsonSerializable(
  converters: jsonSerializableConverters,
  genericArgumentFactories: true,
  createFieldMap: true,
  explicitToJson: true,
)
class PaginationResponse<T> with _$PaginationResponse<T> {
  const PaginationResponse({
    required this.items,
    required this.total,
    required this.page,
    required this.perPage,
    required this.totalPages,
  });

  factory PaginationResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PaginationResponseFromJson<T>(json, fromJsonT);

  /// items
  @JsonKey(name: PaginationResponse.itemsKey_)
  final List<T> items;

  /// total
  @JsonKey(name: PaginationResponse.totalKey_)
  final int total;

  /// page
  @JsonKey(name: PaginationResponse.pageKey_)
  final int page;

  /// perPage
  @JsonKey(name: PaginationResponse.perPageKey_)
  final int perPage;

  /// totalPages
  @JsonKey(name: PaginationResponse.totalPagesKey_)
  final int totalPages;

  static const String itemsKey_ = 'items';

  static const String totalKey_ = 'total';

  static const String pageKey_ = 'page';

  static const String perPageKey_ = 'per_page';

  static const String totalPagesKey_ = 'total_pages';

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PaginationResponseToJson<T>(this, toJsonT);
}
