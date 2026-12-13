/// AdvancedCollectionTupleQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "items": {
///             "type": "array",
///             "title": "Items"
///         }
///     },
///     "type": "object",
///     "required": [
///         "items"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_collection_tuple_query_parameters.freezed.dart';
part 'advanced_collection_tuple_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCollectionTupleQueryParameters
    with _$AdvancedCollectionTupleQueryParameters {
  const AdvancedCollectionTupleQueryParameters({required this.items});

  factory AdvancedCollectionTupleQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCollectionTupleQueryParametersFromJson(json);

  /// items
  @JsonKey(name: AdvancedCollectionTupleQueryParameters.itemsKey_)
  final List<dynamic> items;

  static const String itemsKey_ = 'items';

  Map<String, dynamic> toJson() =>
      _$AdvancedCollectionTupleQueryParametersToJson(this);
}
