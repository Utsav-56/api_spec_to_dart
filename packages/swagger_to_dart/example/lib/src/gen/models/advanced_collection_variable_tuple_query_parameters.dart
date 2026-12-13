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

const _advancedCollectionVariableTupleQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedCollectionVariableTupleQueryParameters',
  'type': 'object',
  'required': ['items'],
  'properties': {
    'items': {
      'type': 'array',
      'items': {'type': 'string'},
    },
  },
};

final class AdvancedCollectionVariableTupleQueryParametersValidator
    extends JsonValidator {
  AdvancedCollectionVariableTupleQueryParametersValidator._();

  static final instance =
      AdvancedCollectionVariableTupleQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedCollectionVariableTupleQueryParametersSchema;
}

extension AdvancedCollectionVariableTupleQueryParametersValidation
    on AdvancedCollectionVariableTupleQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedCollectionVariableTupleQueryParametersValidator
        .instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
