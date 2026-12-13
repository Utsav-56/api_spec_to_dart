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

const _genericGetItemsQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'GenericGetItemsQueryParameters',
  'type': 'object',
  'properties': {
    'page': {
      'type': ['integer', 'null'],
      'minimum': 1,
      'default': 1,
    },
    'per_page': {
      'type': ['integer', 'null'],
      'maximum': 100,
      'minimum': 1,
      'default': 10,
    },
  },
};

final class GenericGetItemsQueryParametersValidator extends JsonValidator {
  GenericGetItemsQueryParametersValidator._();

  static final instance = GenericGetItemsQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema => _genericGetItemsQueryParametersSchema;
}

extension GenericGetItemsQueryParametersValidation
    on GenericGetItemsQueryParameters {
  List<ValidationError>? validate() {
    final result = GenericGetItemsQueryParametersValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
