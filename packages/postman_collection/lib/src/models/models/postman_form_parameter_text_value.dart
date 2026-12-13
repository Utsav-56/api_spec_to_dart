import 'exports.dart';
part 'postman_form_parameter_text_value.freezed.dart';
part 'postman_form_parameter_text_value.g.dart';

@freezed
@jsonSerializable
class PostmanFormParameterTextValue with _$PostmanFormParameterTextValue {
  const PostmanFormParameterTextValue({
    required this.key,
    this.value,
    this.disabled = false,
    this.type,
    this.contentType,
    this.description,
  });

  factory PostmanFormParameterTextValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanFormParameterTextValueFromJson(json);

  /// key
  @JsonKey(name: PostmanFormParameterTextValue.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanFormParameterTextValue.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanFormParameterTextValue.disabledKey_)
  final bool disabled;

  /// type
  @JsonKey(name: PostmanFormParameterTextValue.typeKey_)
  final String? type;

  /// contentType
  @JsonKey(name: PostmanFormParameterTextValue.contentTypeKey_)
  final String? contentType;

  /// description
  @JsonKey(name: PostmanFormParameterTextValue.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String typeKey_ = 'type';

  static const String contentTypeKey_ = 'contentType';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanFormParameterTextValueToJson(this);
}

const _postmanFormParameterTextValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanFormParameterTextValue',
  'properties': {
    'key': {'type': 'string'},
    'value': {
      'type': ['string', 'null'],
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
    'type': {
      'type': ['string', 'null'],
      'enum': ['text', null],
    },
    'contentType': {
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
  },
  'required': ['key'],
};

final class PostmanFormParameterTextValueValidator extends JsonValidator {
  PostmanFormParameterTextValueValidator._();

  static final instance = PostmanFormParameterTextValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanFormParameterTextValueSchema;
}

extension PostmanFormParameterTextValueValidation
    on PostmanFormParameterTextValue {
  List<ValidationError>? validate() {
    final result = PostmanFormParameterTextValueValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
