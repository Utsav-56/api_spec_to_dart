import 'exports.dart';
part 'postman_url_encoded_parameter.freezed.dart';
part 'postman_url_encoded_parameter.g.dart';

@freezed
@jsonSerializable
class PostmanUrlEncodedParameter with _$PostmanUrlEncodedParameter {
  const PostmanUrlEncodedParameter({
    required this.key,
    this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanUrlEncodedParameter.fromJson(Map<String, dynamic> json) =>
      _$PostmanUrlEncodedParameterFromJson(json);

  /// key
  @JsonKey(name: PostmanUrlEncodedParameter.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanUrlEncodedParameter.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanUrlEncodedParameter.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanUrlEncodedParameter.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanUrlEncodedParameterToJson(this);
}

const _postmanUrlEncodedParameterSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanUrlEncodedParameter',
  'type': 'object',
  'properties': {
    'key': {'type': 'string'},
    'value': {
      'type': ['string', 'null'],
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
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

final class PostmanUrlEncodedParameterValidator extends JsonValidator {
  PostmanUrlEncodedParameterValidator._();

  static final instance = PostmanUrlEncodedParameterValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanUrlEncodedParameterSchema;
}

extension PostmanUrlEncodedParameterValidation on PostmanUrlEncodedParameter {
  List<ValidationError>? validate() {
    final result = PostmanUrlEncodedParameterValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
