import 'exports.dart';
part 'postman_description_object_value.freezed.dart';
part 'postman_description_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanDescriptionObjectValue with _$PostmanDescriptionObjectValue {
  const PostmanDescriptionObjectValue({this.content, this.type, this.version});

  factory PostmanDescriptionObjectValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanDescriptionObjectValueFromJson(json);

  /// content
  @JsonKey(name: PostmanDescriptionObjectValue.contentKey_)
  final String? content;

  /// type
  @JsonKey(name: PostmanDescriptionObjectValue.typeKey_)
  final String? type;

  /// version
  @JsonKey(name: PostmanDescriptionObjectValue.versionKey_)
  final dynamic version;

  static const String contentKey_ = 'content';

  static const String typeKey_ = 'type';

  static const String versionKey_ = 'version';

  Map<String, dynamic> toJson() => _$PostmanDescriptionObjectValueToJson(this);
}

const _postmanDescriptionObjectValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanDescriptionObjectValue',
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
};

final class PostmanDescriptionObjectValueValidator extends JsonValidator {
  PostmanDescriptionObjectValueValidator._();

  static final instance = PostmanDescriptionObjectValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanDescriptionObjectValueSchema;
}

extension PostmanDescriptionObjectValueValidation
    on PostmanDescriptionObjectValue {
  List<ValidationError>? validate() {
    final result = PostmanDescriptionObjectValueValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
