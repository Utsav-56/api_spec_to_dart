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

const _advancedCollectionListQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedCollectionListQueryParameters',
  'type': 'object',
  'properties': {
    'items': {
      'type': ['array', 'null'],
      'items': {'type': 'string'},
      'default': ['default'],
    },
  },
};

final class AdvancedCollectionListQueryParametersValidator
    extends JsonValidator {
  AdvancedCollectionListQueryParametersValidator._();

  static final instance = AdvancedCollectionListQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedCollectionListQueryParametersSchema;
}

extension AdvancedCollectionListQueryParametersValidation
    on AdvancedCollectionListQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedCollectionListQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
