import 'exports.dart';
part 'category_response.freezed.dart';
part 'category_response.g.dart';

@freezed
@jsonSerializable
class CategoryResponse with _$CategoryResponse {
  const CategoryResponse({required this.id, required this.name});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  /// id
  @JsonKey(name: CategoryResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: CategoryResponse.nameKey_)
  final String name;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}

const _categoryResponseSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'CategoryResponse',
  'properties': {
    'id': {'type': 'integer'},
    'name': {'type': 'string'},
  },
  'type': 'object',
  'required': ['id', 'name'],
};

final class CategoryResponseValidator extends JsonValidator {
  CategoryResponseValidator._();

  static final instance = CategoryResponseValidator._();

  @override
  Map<String, dynamic> get rawSchema => _categoryResponseSchema;
}

extension CategoryResponseValidation on CategoryResponse {
  List<ValidationError>? validate() {
    final result = CategoryResponseValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
