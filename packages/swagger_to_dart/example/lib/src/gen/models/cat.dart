import 'exports.dart';
part 'cat.freezed.dart';
part 'cat.g.dart';

@freezed
@jsonSerializable
class Cat with _$Cat {
  const Cat({
    required this.name,
    this.type = 'cat',
    required this.meowCuteness,
  });

  factory Cat.fromJson(Map<String, dynamic> json) => _$CatFromJson(json);

  /// name
  @JsonKey(name: Cat.nameKey_)
  final String name;

  /// type
  @JsonKey(name: Cat.typeKey_)
  final String type;

  /// meowCuteness
  @JsonKey(name: Cat.meowCutenessKey_)
  final int meowCuteness;

  static const String nameKey_ = 'name';

  static const String typeKey_ = 'type';

  static const String meowCutenessKey_ = 'meow_cuteness';

  Map<String, dynamic> toJson() => _$CatToJson(this);
}

const _catSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'Cat',
  'properties': {
    'name': {'type': 'string'},
    'type': {
      'type': ['string', 'null'],
      'default': 'cat',
      'enum': ['cat', null],
    },
    'meow_cuteness': {'type': 'integer', 'maximum': 10.0, 'minimum': 0.0},
  },
  'type': 'object',
  'required': ['name', 'meow_cuteness'],
};

final class CatValidator extends JsonValidator {
  CatValidator._();

  static final instance = CatValidator._();

  @override
  Map<String, dynamic> get rawSchema => _catSchema;
}

extension CatValidation on Cat {
  List<ValidationError>? validate() {
    final result = CatValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
