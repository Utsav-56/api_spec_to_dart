/// GenericGetItemsQueryParameters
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
part 'generic_get_items_query_parameters.freezed.dart';
part 'generic_get_items_query_parameters.g.dart';

@freezed
@jsonSerializable
class GenericGetItemsQueryParameters with _$GenericGetItemsQueryParameters {
  const GenericGetItemsQueryParameters({this.page = 1, this.perPage = 10});

  factory GenericGetItemsQueryParameters.fromJson(Map<String, dynamic> json) =>
      _$GenericGetItemsQueryParametersFromJson(json);

  /// page
  @JsonKey(name: GenericGetItemsQueryParameters.pageKey_)
  final int page;

  /// perPage
  @JsonKey(name: GenericGetItemsQueryParameters.perPageKey_)
  final int perPage;

  static const String pageKey_ = 'page';

  static const String perPageKey_ = 'per_page';

  Map<String, dynamic> toJson() => _$GenericGetItemsQueryParametersToJson(this);
}
