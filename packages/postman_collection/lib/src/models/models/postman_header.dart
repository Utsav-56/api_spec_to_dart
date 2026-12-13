import 'exports.dart';
part 'postman_header.freezed.dart';
part 'postman_header.g.dart';

@freezed
@jsonSerializable
class PostmanHeader with _$PostmanHeader {
  const PostmanHeader({
    required this.key,
    required this.value,
    this.disabled = false,
    this.description,
  });

  factory PostmanHeader.fromJson(Map<String, dynamic> json) =>
      _$PostmanHeaderFromJson(json);

  /// key
  @JsonKey(name: PostmanHeader.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanHeader.valueKey_)
  final String value;

  /// disabled
  @JsonKey(name: PostmanHeader.disabledKey_)
  final bool disabled;

  /// description
  @JsonKey(name: PostmanHeader.descriptionKey_)
  final PostmanDescription? description;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String disabledKey_ = 'disabled';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$PostmanHeaderToJson(this);
}

const _postmanHeaderSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanHeader',
  'type': 'object',
  'properties': {
    'key': {'type': 'string'},
    'value': {'type': 'string'},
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
  'required': ['key', 'value'],
};

final class PostmanHeaderValidator extends JsonValidator {
  PostmanHeaderValidator._();

  static final instance = PostmanHeaderValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanHeaderSchema;
}

extension PostmanHeaderValidation on PostmanHeader {
  List<ValidationError>? validate() {
    final result = PostmanHeaderValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
