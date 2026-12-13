import 'exports.dart';
part 'isbn_model.freezed.dart';
part 'isbn_model.g.dart';

@freezed
@jsonSerializable
class IsbnModel with _$IsbnModel {
  const IsbnModel({required this.isbn});

  factory IsbnModel.fromJson(Map<String, dynamic> json) =>
      _$IsbnModelFromJson(json);

  /// isbn
  @JsonKey(name: IsbnModel.isbnKey_)
  final String isbn;

  static const String isbnKey_ = 'isbn';

  Map<String, dynamic> toJson() => _$IsbnModelToJson(this);
}

const _isbnModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'IsbnModel',
  'properties': {
    'isbn': {'type': 'string'},
  },
  'type': 'object',
  'required': ['isbn'],
};

final class IsbnModelValidator extends JsonValidator {
  IsbnModelValidator._();

  static final instance = IsbnModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _isbnModelSchema;
}

extension IsbnModelValidation on IsbnModel {
  List<ValidationError>? validate() {
    final result = IsbnModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
