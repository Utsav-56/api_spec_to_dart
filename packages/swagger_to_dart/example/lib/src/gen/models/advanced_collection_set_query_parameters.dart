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

const _advancedCollectionSetQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedCollectionSetQueryParameters',
  'type': 'object',
  'properties': {
    'items': {
      'type': ['array', 'null'],
      'uniqueItems': true,
      'items': {'type': 'integer'},
      'default': [1, 2, 3],
    },
  },
};

final class AdvancedCollectionSetQueryParametersValidator
    extends JsonValidator {
  AdvancedCollectionSetQueryParametersValidator._();

  static final instance = AdvancedCollectionSetQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedCollectionSetQueryParametersSchema;
}

extension AdvancedCollectionSetQueryParametersValidation
    on AdvancedCollectionSetQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedCollectionSetQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
