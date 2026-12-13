/// AdvancedCollectionSetQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "items": {
///             "type": "array",
///             "items": {
///                 "type": "integer"
///             },
///             "default": [
///                 1,
///                 2,
///                 3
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
part 'advanced_collection_set_query_parameters.freezed.dart';
part 'advanced_collection_set_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCollectionSetQueryParameters
    with _$AdvancedCollectionSetQueryParameters {
  const AdvancedCollectionSetQueryParameters({this.items = const [1, 2, 3]});

  factory AdvancedCollectionSetQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCollectionSetQueryParametersFromJson(json);

  /// items
  @JsonKey(name: AdvancedCollectionSetQueryParameters.itemsKey_)
  final List<int> items;

  static const String itemsKey_ = 'items';

  Map<String, dynamic> toJson() =>
      _$AdvancedCollectionSetQueryParametersToJson(this);
}
