import 'exports.dart';
part 'postman_query_param.freezed.dart';
part 'postman_query_param.g.dart';

@freezed
@jsonSerializable
class PostmanQueryParam with _$PostmanQueryParam {
  const PostmanQueryParam({
    this.key,
    this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanQueryParam.fromJson(Map<String, dynamic> json) =>
      _$PostmanQueryParamFromJson(json);

  /// key
  @JsonKey(name: PostmanQueryParam.keyKey_)
  final String? key;

  /// value
  @JsonKey(name: PostmanQueryParam.valueKey_)
  final String? value;

  /// disabled
  @JsonKey(name: PostmanQueryParam.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanQueryParam.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanQueryParamToJson(this);
}

const _postmanQueryParamSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanQueryParam',
  'type': 'object',
  'properties': {
    'key': {
      'type': ['string', 'null'],
    },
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
};

final class PostmanQueryParamValidator extends JsonValidator {
  PostmanQueryParamValidator._();

  static final instance = PostmanQueryParamValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanQueryParamSchema;
}

extension PostmanQueryParamValidation on PostmanQueryParam {
  List<ValidationError>? validate() {
    final result = PostmanQueryParamValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
