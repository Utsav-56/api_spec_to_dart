/// AdvancedCollectionListQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "items": {
///             "type": "array",
///             "items": {
///                 "type": "string"
///             },
///             "default": [
///                 "default"
///             ],
///             "title": "Items"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_collection_list_query_parameters.freezed.dart';
part 'advanced_collection_list_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCollectionListQueryParameters
    with _$AdvancedCollectionListQueryParameters {
  const AdvancedCollectionListQueryParameters({this.items = const ['default']});

  factory AdvancedCollectionListQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCollectionListQueryParametersFromJson(json);

  /// items
  @JsonKey(name: AdvancedCollectionListQueryParameters.itemsKey_)
  final List<String> items;

  static const String itemsKey_ = 'items';

  Map<String, dynamic> toJson() =>
      _$AdvancedCollectionListQueryParametersToJson(this);
}
