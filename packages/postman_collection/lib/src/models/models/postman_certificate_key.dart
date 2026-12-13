import 'exports.dart';
part 'postman_certificate_key.freezed.dart';
part 'postman_certificate_key.g.dart';

@freezed
@jsonSerializable
class PostmanCertificateKey with _$PostmanCertificateKey {
  const PostmanCertificateKey({this.src});

  factory PostmanCertificateKey.fromJson(Map<String, dynamic> json) =>
      _$PostmanCertificateKeyFromJson(json);

  /// src
  @JsonKey(name: PostmanCertificateKey.srcKey_)
  final dynamic src;

  static const String srcKey_ = 'src';

  Map<String, dynamic> toJson() => _$PostmanCertificateKeyToJson(this);
}

const _postmanCertificateKeySchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanCertificateKey',
  'type': 'object',
  'properties': {'src': <String, dynamic>{}},
};

final class PostmanCertificateKeyValidator extends JsonValidator {
  PostmanCertificateKeyValidator._();

  static final instance = PostmanCertificateKeyValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanCertificateKeySchema;
}

extension PostmanCertificateKeyValidation on PostmanCertificateKey {
  List<ValidationError>? validate() {
    final result = PostmanCertificateKeyValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
