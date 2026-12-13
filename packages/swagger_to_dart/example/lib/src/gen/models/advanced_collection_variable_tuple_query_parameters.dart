/// AdvancedCollectionVariableTupleQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "items": {
///             "type": "array",
///             "items": {
///                 "type": "string"
///             },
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
part 'advanced_collection_variable_tuple_query_parameters.freezed.dart';
part 'advanced_collection_variable_tuple_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCollectionVariableTupleQueryParameters
    with _$AdvancedCollectionVariableTupleQueryParameters {
  const AdvancedCollectionVariableTupleQueryParameters({required this.items});

  factory AdvancedCollectionVariableTupleQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCollectionVariableTupleQueryParametersFromJson(json);

  /// items
  @JsonKey(name: AdvancedCollectionVariableTupleQueryParameters.itemsKey_)
  final List<String> items;

  static const String itemsKey_ = 'items';

  Map<String, dynamic> toJson() =>
      _$AdvancedCollectionVariableTupleQueryParametersToJson(this);
}
