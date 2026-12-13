import 'exports.dart';
part 'generic_get_categories_query_parameters.freezed.dart';
part 'generic_get_categories_query_parameters.g.dart';

@freezed
@jsonSerializable
class GenericGetCategoriesQueryParameters
    with _$GenericGetCategoriesQueryParameters {
  const GenericGetCategoriesQueryParameters({this.page = 1, this.perPage = 10});

  factory GenericGetCategoriesQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$GenericGetCategoriesQueryParametersFromJson(json);

  /// page
  @JsonKey(name: GenericGetCategoriesQueryParameters.pageKey_)
  final int page;

  /// perPage
  @JsonKey(name: GenericGetCategoriesQueryParameters.perPageKey_)
  final int perPage;

  static const String pageKey_ = 'page';

  static const String perPageKey_ = 'per_page';

  Map<String, dynamic> toJson() =>
      _$GenericGetCategoriesQueryParametersToJson(this);
}

const _genericGetCategoriesQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'GenericGetCategoriesQueryParameters',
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

final class GenericGetCategoriesQueryParametersValidator extends JsonValidator {
  GenericGetCategoriesQueryParametersValidator._();

  static final instance = GenericGetCategoriesQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _genericGetCategoriesQueryParametersSchema;
}

extension GenericGetCategoriesQueryParametersValidation
    on GenericGetCategoriesQueryParameters {
  List<ValidationError>? validate() {
    final result = GenericGetCategoriesQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
