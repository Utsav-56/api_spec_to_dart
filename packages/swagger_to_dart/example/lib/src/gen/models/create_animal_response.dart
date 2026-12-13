/// CreateAnimalResponse
///
/// ```json
/// {
///     "properties": {
///         "animal": {
///             "anyOf": [
///                 {
///                     "$ref": "#/components/schemas/Dog"
///                 },
///                 {
///                     "$ref": "#/components/schemas/Cat"
///                 },
///                 {
///                     "$ref": "#/components/schemas/Parrot"
///                 }
///             ],
///             "title": "Animal"
///         },
///         "message": {
///             "type": "string",
///             "title": "Message"
///         }
///     },
///     "type": "object",
///     "required": [
///         "animal",
///         "message"
///     ],
///     "title": "CreateAnimalResponse"
/// }
/// ```
library;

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
