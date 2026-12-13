/// Dog
///
/// ```json
/// {
///     "properties": {
///         "name": {
///             "type": "string",
///             "description": "The animal's name",
///             "title": "Name"
///         },
///         "type": {
///             "type": "string",
///             "const": "dog",
///             "default": "dog",
///             "title": "Type"
///         },
///         "bark_loudness": {
///             "type": "integer",
///             "description": "How loud the dog barks (0-10)",
///             "title": "Bark Loudness"
///         }
///     },
///     "type": "object",
///     "required": [
///         "name",
///         "bark_loudness"
///     ],
///     "title": "Dog"
/// }
/// ```
library;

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
