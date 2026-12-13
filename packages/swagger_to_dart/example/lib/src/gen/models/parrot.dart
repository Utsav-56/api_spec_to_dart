/// Parrot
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
///             "const": "parrot",
///             "default": "parrot",
///             "title": "Type"
///         },
///         "phrases": {
///             "type": "array",
///             "items": {
///                 "type": "string"
///             },
///             "description": "Phrases the parrot can say",
///             "title": "Phrases"
///         }
///     },
///     "type": "object",
///     "required": [
///         "name",
///         "phrases"
///     ],
///     "title": "Parrot"
/// }
/// ```
library;

import 'exports.dart';
part 'parrot.freezed.dart';
part 'parrot.g.dart';

@freezed
@jsonSerializable
class Parrot with _$Parrot {
  const Parrot({
    required this.name,
    this.type = 'parrot',
    required this.phrases,
  });

  factory Parrot.fromJson(Map<String, dynamic> json) => _$ParrotFromJson(json);

  /// name
  @JsonKey(name: Parrot.nameKey_)
  final String name;

  /// type
  @JsonKey(name: Parrot.typeKey_)
  final String type;

  /// phrases
  @JsonKey(name: Parrot.phrasesKey_)
  final List<String> phrases;

  static const String nameKey_ = 'name';

  static const String typeKey_ = 'type';

  static const String phrasesKey_ = 'phrases';

  Map<String, dynamic> toJson() => _$ParrotToJson(this);
}
