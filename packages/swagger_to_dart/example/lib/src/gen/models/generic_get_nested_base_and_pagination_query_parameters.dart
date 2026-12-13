import 'exports.dart';
part 'generic_get_nested_base_and_pagination_query_parameters.freezed.dart';
part 'generic_get_nested_base_and_pagination_query_parameters.g.dart';

@freezed
@jsonSerializable
class GenericGetNestedBaseAndPaginationQueryParameters
    with _$GenericGetNestedBaseAndPaginationQueryParameters {
  const GenericGetNestedBaseAndPaginationQueryParameters({
    this.page = 1,
    this.perPage = 10,
  });

  factory GenericGetNestedBaseAndPaginationQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$GenericGetNestedBaseAndPaginationQueryParametersFromJson(json);

  /// page
  @JsonKey(name: GenericGetNestedBaseAndPaginationQueryParameters.pageKey_)
  final int page;

  /// perPage
  @JsonKey(name: GenericGetNestedBaseAndPaginationQueryParameters.perPageKey_)
  final int perPage;

  static const String pageKey_ = 'page';

  static const String perPageKey_ = 'per_page';

  Map<String, dynamic> toJson() =>
      _$GenericGetNestedBaseAndPaginationQueryParametersToJson(this);
}

const _genericGetNestedBaseAndPaginationQueryParametersSchema =
    <String, dynamic>{
      '\$schema': 'http://json-schema.org/draft-07/schema#',
      '\$id': 'GenericGetNestedBaseAndPaginationQueryParameters',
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

final class GenericGetNestedBaseAndPaginationQueryParametersValidator
    extends JsonValidator {
  GenericGetNestedBaseAndPaginationQueryParametersValidator._();

  static final instance =
      GenericGetNestedBaseAndPaginationQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _genericGetNestedBaseAndPaginationQueryParametersSchema;
}

extension GenericGetNestedBaseAndPaginationQueryParametersValidation
    on GenericGetNestedBaseAndPaginationQueryParameters {
  List<ValidationError>? validate() {
    final result = GenericGetNestedBaseAndPaginationQueryParametersValidator
        .instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
