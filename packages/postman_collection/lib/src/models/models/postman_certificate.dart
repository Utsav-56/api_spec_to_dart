import 'exports.dart';
part 'postman_certificate.freezed.dart';
part 'postman_certificate.g.dart';

@freezed
@jsonSerializable
class PostmanCertificate with _$PostmanCertificate {
  const PostmanCertificate({
    this.name,
    this.matches,
    this.key,
    this.cert,
    this.passphrase,
  });

  factory PostmanCertificate.fromJson(Map<String, dynamic> json) =>
      _$PostmanCertificateFromJson(json);

  /// name
  @JsonKey(name: PostmanCertificate.nameKey_)
  final String? name;

  /// matches
  @JsonKey(name: PostmanCertificate.matchesKey_)
  final List<String>? matches;

  /// key
  @JsonKey(name: PostmanCertificate.keyKey_)
  final PostmanCertificateKey? key;

  /// cert
  @JsonKey(name: PostmanCertificate.certKey_)
  final PostmanCertificateCert? cert;

  /// passphrase
  @JsonKey(name: PostmanCertificate.passphraseKey_)
  final String? passphrase;

  static const String nameKey_ = 'name';

  static const String matchesKey_ = 'matches';

  static const String keyKey_ = 'key';

  static const String certKey_ = 'cert';

  static const String passphraseKey_ = 'passphrase';

  Map<String, dynamic> toJson() => _$PostmanCertificateToJson(this);
}

const _postmanCertificateSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanCertificate',
  'type': 'object',
  'properties': {
    'name': {
      'type': ['string', 'null'],
    },
    'matches': {
      'type': ['array', 'null'],
      'items': {'type': 'string'},
    },
    'key': {
      'type': ['object', 'null'],
      'properties': {'src': <String, dynamic>{}},
    },
    'cert': {
      'type': ['object', 'null'],
      'properties': {'src': <String, dynamic>{}},
    },
    'passphrase': {
      'type': ['string', 'null'],
    },
  },
};

final class PostmanCertificateValidator extends JsonValidator {
  PostmanCertificateValidator._();

  static final instance = PostmanCertificateValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanCertificateSchema;
}

extension PostmanCertificateValidation on PostmanCertificate {
  List<ValidationError>? validate() {
    final result = PostmanCertificateValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
