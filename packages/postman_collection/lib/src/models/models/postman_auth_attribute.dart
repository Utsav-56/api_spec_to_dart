import 'exports.dart';
part 'postman_auth_attribute.freezed.dart';
part 'postman_auth_attribute.g.dart';

@freezed
@jsonSerializable
class PostmanAuthAttribute with _$PostmanAuthAttribute {
  const PostmanAuthAttribute({required this.key, this.value, this.type});

  factory PostmanAuthAttribute.fromJson(Map<String, dynamic> json) =>
      _$PostmanAuthAttributeFromJson(json);

  /// key
  @JsonKey(name: PostmanAuthAttribute.keyKey_)
  final String key;

  /// value
  @JsonKey(name: PostmanAuthAttribute.valueKey_)
  final dynamic value;

  /// type
  @JsonKey(name: PostmanAuthAttribute.typeKey_)
  final String? type;

  static const String keyKey_ = 'key';

  static const String valueKey_ = 'value';

  static const String typeKey_ = 'type';

  Map<String, dynamic> toJson() => _$PostmanAuthAttributeToJson(this);
}

const _postmanAuthAttributeSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanAuthAttribute',
  'type': 'object',
  'properties': {
    'key': {'type': 'string'},
    'value': <String, dynamic>{},
    'type': {
      'type': ['string', 'null'],
    },
  },
  'required': ['key'],
};

final class PostmanAuthAttributeValidator extends JsonValidator {
  PostmanAuthAttributeValidator._();

  static final instance = PostmanAuthAttributeValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanAuthAttributeSchema;
}

extension PostmanAuthAttributeValidation on PostmanAuthAttribute {
  List<ValidationError>? validate() {
    final result = PostmanAuthAttributeValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
