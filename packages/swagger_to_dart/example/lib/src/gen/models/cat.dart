/// Cat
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
///             "const": "cat",
///             "default": "cat",
///             "title": "Type"
///         },
///         "meow_cuteness": {
///             "type": "integer",
///             "description": "How cute the cat's meow is (0-10)",
///             "title": "Meow Cuteness Level"
///         }
///     },
///     "type": "object",
///     "required": [
///         "name",
///         "meow_cuteness"
///     ],
///     "title": "Cat"
/// }
/// ```
library;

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
