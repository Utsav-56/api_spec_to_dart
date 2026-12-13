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

const _advancedCollectionTupleQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedCollectionTupleQueryParameters',
  'type': 'object',
  'required': ['items'],
  'properties': {
    'items': {
      'type': 'array',
      'minItems': 3,
      'maxItems': 3,
      'items': [
        {'type': 'integer'},
        {'type': 'string'},
        {'type': 'boolean'},
      ],
    },
  },
};

final class AdvancedCollectionTupleQueryParametersValidator
    extends JsonValidator {
  AdvancedCollectionTupleQueryParametersValidator._();

  static final instance = AdvancedCollectionTupleQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedCollectionTupleQueryParametersSchema;
}

extension AdvancedCollectionTupleQueryParametersValidation
    on AdvancedCollectionTupleQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedCollectionTupleQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
