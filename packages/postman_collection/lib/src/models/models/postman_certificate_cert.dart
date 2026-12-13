import 'exports.dart';
part 'postman_certificate_cert.freezed.dart';
part 'postman_certificate_cert.g.dart';

@freezed
@jsonSerializable
class PostmanCertificateCert with _$PostmanCertificateCert {
  const PostmanCertificateCert({this.src});

  factory PostmanCertificateCert.fromJson(Map<String, dynamic> json) =>
      _$PostmanCertificateCertFromJson(json);

  /// src
  @JsonKey(name: PostmanCertificateCert.srcKey_)
  final dynamic src;

  static const String srcKey_ = 'src';

  Map<String, dynamic> toJson() => _$PostmanCertificateCertToJson(this);
}

const _postmanCertificateCertSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanCertificateCert',
  'type': 'object',
  'properties': {'src': <String, dynamic>{}},
};

final class PostmanCertificateCertValidator extends JsonValidator {
  PostmanCertificateCertValidator._();

  static final instance = PostmanCertificateCertValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanCertificateCertSchema;
}

extension PostmanCertificateCertValidation on PostmanCertificateCert {
  List<ValidationError>? validate() {
    final result = PostmanCertificateCertValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
