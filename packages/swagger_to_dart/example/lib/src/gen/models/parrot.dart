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

const _parrotSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'Parrot',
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
};

final class ParrotValidator extends JsonValidator {
  ParrotValidator._();

  static final instance = ParrotValidator._();

  @override
  Map<String, dynamic> get rawSchema => _parrotSchema;
}

extension ParrotValidation on Parrot {
  List<ValidationError>? validate() {
    final result = ParrotValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
