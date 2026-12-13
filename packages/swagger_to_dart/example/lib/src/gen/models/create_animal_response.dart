import 'exports.dart';
part 'create_animal_response.freezed.dart';
part 'create_animal_response.g.dart';

@freezed
@jsonSerializable
class CreateAnimalResponse with _$CreateAnimalResponse {
  const CreateAnimalResponse({required this.animal, required this.message});

  factory CreateAnimalResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateAnimalResponseFromJson(json);

  /// animal
  @JsonKey(name: CreateAnimalResponse.animalKey_)
  final Animal animal;

  /// message
  @JsonKey(name: CreateAnimalResponse.messageKey_)
  final String message;

  static const String animalKey_ = 'animal';

  static const String messageKey_ = 'message';

  Map<String, dynamic> toJson() => _$CreateAnimalResponseToJson(this);
}

const _createAnimalResponseSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'CreateAnimalResponse',
  'properties': {
    'animal': {
      'anyOf': [
        {
          'properties': {
            'name': {'type': 'string'},
            'type': {
              'type': ['string', 'null'],
              'default': 'dog',
              'enum': ['dog', null],
            },
            'bark_loudness': {
              'type': 'integer',
              'maximum': 10.0,
              'minimum': 0.0,
            },
          },
          'type': 'object',
          'required': ['name', 'bark_loudness'],
        },
        {
          'properties': {
            'name': {'type': 'string'},
            'type': {
              'type': ['string', 'null'],
              'default': 'cat',
              'enum': ['cat', null],
            },
            'meow_cuteness': {
              'type': 'integer',
              'maximum': 10.0,
              'minimum': 0.0,
            },
          },
          'type': 'object',
          'required': ['name', 'meow_cuteness'],
        },
        {
          'properties': {
            'name': {'type': 'string'},
            'type': {
              'type': ['string', 'null'],
              'default': 'parrot',
              'enum': ['parrot', null],
            },
            'phrases': {
              'items': {'type': 'string'},
              'type': 'array',
            },
          },
          'type': 'object',
          'required': ['name', 'phrases'],
        },
      ],
    },
    'message': {'type': 'string'},
  },
  'type': 'object',
  'required': ['animal', 'message'],
};

final class CreateAnimalResponseValidator extends JsonValidator {
  CreateAnimalResponseValidator._();

  static final instance = CreateAnimalResponseValidator._();

  @override
  Map<String, dynamic> get rawSchema => _createAnimalResponseSchema;
}

extension CreateAnimalResponseValidation on CreateAnimalResponse {
  List<ValidationError>? validate() {
    final result = CreateAnimalResponseValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
