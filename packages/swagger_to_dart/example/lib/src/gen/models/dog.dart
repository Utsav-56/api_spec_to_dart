import 'exports.dart';
part 'dog.freezed.dart';
part 'dog.g.dart';

@freezed
@jsonSerializable
class Dog with _$Dog {
  const Dog({
    required this.name,
    this.type = 'dog',
    required this.barkLoudness,
  });

  factory Dog.fromJson(Map<String, dynamic> json) => _$DogFromJson(json);

  /// name
  @JsonKey(name: Dog.nameKey_)
  final String name;

  /// type
  @JsonKey(name: Dog.typeKey_)
  final String type;

  /// barkLoudness
  @JsonKey(name: Dog.barkLoudnessKey_)
  final int barkLoudness;

  static const String nameKey_ = 'name';

  static const String typeKey_ = 'type';

  static const String barkLoudnessKey_ = 'bark_loudness';

  Map<String, dynamic> toJson() => _$DogToJson(this);
}

const _dogSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'Dog',
  'properties': {
    'name': {'type': 'string'},
    'type': {
      'type': ['string', 'null'],
      'default': 'dog',
      'enum': ['dog', null],
    },
    'bark_loudness': {'type': 'integer', 'maximum': 10.0, 'minimum': 0.0},
  },
  'type': 'object',
  'required': ['name', 'bark_loudness'],
};

final class DogValidator extends JsonValidator {
  DogValidator._();

  static final instance = DogValidator._();

  @override
  Map<String, dynamic> get rawSchema => _dogSchema;
}

extension DogValidation on Dog {
  List<ValidationError>? validate() {
    final result = DogValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
