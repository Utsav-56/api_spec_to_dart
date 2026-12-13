import 'exports.dart';
part 'postman_form_parameter_file_value.freezed.dart';
part 'postman_form_parameter_file_value.g.dart';

@freezed
@jsonSerializable
class PostmanFormParameterFileValue with _$PostmanFormParameterFileValue {
  const PostmanFormParameterFileValue({
    required this.key,
    this.src,
    this.disabled = false,
    this.type,
    this.contentType,
    this.description,
  });

  factory PostmanFormParameterFileValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanFormParameterFileValueFromJson(json);

  /// key
  @JsonKey(name: PostmanFormParameterFileValue.keyKey_)
  final String key;

  /// src
  @JsonKey(name: PostmanFormParameterFileValue.srcKey_)
  final PostmanFormParameterFileValueSrc? src;

  /// disabled
  @JsonKey(name: PostmanFormParameterFileValue.disabledKey_)
  final bool disabled;

  /// type
  @JsonKey(name: PostmanFormParameterFileValue.typeKey_)
  final String? type;

  /// contentType
  @JsonKey(name: PostmanFormParameterFileValue.contentTypeKey_)
  final String? contentType;

  /// description
  @JsonKey(name: PostmanFormParameterFileValue.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String srcKey_ = 'src';

  static const String disabledKey_ = 'disabled';

  static const String typeKey_ = 'type';

  static const String contentTypeKey_ = 'contentType';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanFormParameterFileValueToJson(this);
}

const _postmanFormParameterFileValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanFormParameterFileValue',
  'properties': {
    'key': {'type': 'string'},
    'src': {
      'type': ['array', 'string', 'null'],
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
    'type': {
      'type': ['string', 'null'],
      'enum': ['file', null],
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

final class PostmanFormParameterFileValueValidator extends JsonValidator {
  PostmanFormParameterFileValueValidator._();

  static final instance = PostmanFormParameterFileValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanFormParameterFileValueSchema;
}

extension PostmanFormParameterFileValueValidation
    on PostmanFormParameterFileValue {
  List<ValidationError>? validate() {
    final result = PostmanFormParameterFileValueValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
