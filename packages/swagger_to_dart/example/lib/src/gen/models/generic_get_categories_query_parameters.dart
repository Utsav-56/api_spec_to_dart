/// GenericGetCategoriesQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "page": {
///             "type": "integer",
///             "default": 1,
///             "title": "Page"
///         },
///         "per_page": {
///             "type": "integer",
///             "default": 10,
///             "title": "Per Page"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'generic_get_categories_query_parameters.freezed.dart';
part 'generic_get_categories_query_parameters.g.dart';

@freezed
@jsonSerializable
class GenericGetCategoriesQueryParameters
    with _$GenericGetCategoriesQueryParameters {
  const GenericGetCategoriesQueryParameters({this.page = 1, this.perPage = 10});

  factory GenericGetCategoriesQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$GenericGetCategoriesQueryParametersFromJson(json);

  /// page
  @JsonKey(name: GenericGetCategoriesQueryParameters.pageKey_)
  final int page;

  /// perPage
  @JsonKey(name: GenericGetCategoriesQueryParameters.perPageKey_)
  final int perPage;

  static const String pageKey_ = 'page';

  static const String perPageKey_ = 'per_page';

  Map<String, dynamic> toJson() =>
      _$GenericGetCategoriesQueryParametersToJson(this);
}
