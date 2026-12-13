import 'exports.dart';
part 'postman_variable.freezed.dart';
part 'postman_variable.g.dart';

@freezed
@jsonSerializable
class PostmanVariable with _$PostmanVariable {
  const PostmanVariable({
    this.id,
    this.key,
    this.value,
    this.type,
    this.name,
    this.description,
    this.system = false,
    this.disabled = false,
  });

  factory PostmanVariable.fromJson(Map<String, dynamic> json) =>
      _$PostmanVariableFromJson(json);

  /// id
  @JsonKey(name: PostmanVariable.idKey_)
  final String? id;

  /// key
  @JsonKey(name: PostmanVariable.keyKey_)
  final String? key;

  /// value
  @JsonKey(name: PostmanVariable.valueKey_)
  final dynamic value;

  /// type
  @JsonKey(name: PostmanVariable.typeKey_)
  final PostmanVariableType? type;

  /// name
  @JsonKey(name: PostmanVariable.nameKey_)
  final String? name;

  /// description
  @JsonKey(name: PostmanVariable.descriptionKey_)
  final PostmanDescription? description;

  /// system
  @JsonKey(name: PostmanVariable.systemKey_)
  final bool system;

  /// disabled
  @JsonKey(name: PostmanVariable.disabledKey_)
  final bool disabled;

  static const String idKey_ = 'id';

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String typeKey_ = 'type';

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String systemKey_ = 'system';

  static const String disabledKey_ = 'disabled';

  Map<String, dynamic> toJson() => _$PostmanVariableToJson(this);
}

const _postmanVariableSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanVariable',
  'type': 'object',
  'properties': {
    'id': {
      'type': ['string', 'null'],
    },
    'key': {
      'type': ['string', 'null'],
    },
    'value': <String, dynamic>{},
    'type': {
      'type': ['string', 'null'],
      'enum': ['string', 'boolean', 'any', 'number', null],
    },
    'name': {
      'type': ['string', 'null'],
    },
    'description': {
      'oneOf': [
        {
          'type': 'object',
          'properties': {
            'content': {
              'type': ['string', 'null'],
            },
            'type': {
              'type': ['string', 'null'],
            },
            'version': <String, dynamic>{},
          },
        },
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'system': {
      'type': ['boolean', 'null'],
      'default': false,
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
  'anyOf': [
    {
      'required': ['id'],
    },
    {
      'required': ['key'],
    },
    {
      'required': ['id', 'key'],
    },
  ],
};

final class PostmanVariableValidator extends JsonValidator {
  PostmanVariableValidator._();

  static final instance = PostmanVariableValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanVariableSchema;
}

extension PostmanVariableValidation on PostmanVariable {
  List<ValidationError>? validate() {
    final result = PostmanVariableValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
