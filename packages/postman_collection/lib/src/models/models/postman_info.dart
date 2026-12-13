import 'exports.dart';
part 'postman_info.freezed.dart';
part 'postman_info.g.dart';

@freezed
@jsonSerializable
class PostmanInfo with _$PostmanInfo {
  const PostmanInfo({
    required this.name,
    this.postmanId,
    this.description,
    this.version,
    required this.schema,
  });

  factory PostmanInfo.fromJson(Map<String, dynamic> json) =>
      _$PostmanInfoFromJson(json);

  /// name
  @JsonKey(name: PostmanInfo.nameKey_)
  final String name;

  /// postmanId
  @JsonKey(name: PostmanInfo.postmanIdKey_)
  final String? postmanId;

  /// description
  @JsonKey(name: PostmanInfo.descriptionKey_)
  final PostmanDescription? description;

  /// version
  @JsonKey(name: PostmanInfo.versionKey_)
  final PostmanVersion? version;

  /// schema
  @JsonKey(name: PostmanInfo.schemaKey_)
  final String schema;

  static const String nameKey_ = 'name';

  static const String postmanIdKey_ = '_postman_id';

  static const String descriptionKey_ = 'description';

  static const String versionKey_ = 'version';

  static const String schemaKey_ = 'schema';

  Map<String, dynamic> toJson() => _$PostmanInfoToJson(this);
}

const _postmanInfoSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanInfo',
  'type': 'object',
  'properties': {
    'name': {'type': 'string'},
    '_postman_id': {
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
    'version': {
      'anyOf': [
        {
          'oneOf': [
            {
              'type': 'object',
              'properties': {
                'major': {'minimum': 0, 'type': 'integer'},
                'minor': {'minimum': 0, 'type': 'integer'},
                'patch': {'minimum': 0, 'type': 'integer'},
                'identifier': {
                  'type': ['string', 'null'],
                  'maxLength': 10,
                },
                'meta': <String, dynamic>{},
              },
              'required': ['major', 'minor', 'patch'],
            },
            {'type': 'string'},
          ],
        },
        {'type': 'null'},
      ],
    },
    'schema': {'type': 'string'},
  },
  'required': ['name', 'schema'],
};

final class PostmanInfoValidator extends JsonValidator {
  PostmanInfoValidator._();

  static final instance = PostmanInfoValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanInfoSchema;
}

extension PostmanInfoValidation on PostmanInfo {
  List<ValidationError>? validate() {
    final result = PostmanInfoValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
