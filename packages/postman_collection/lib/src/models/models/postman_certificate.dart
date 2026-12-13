/// certificate
///
/// ```json
/// {
///     "properties": {
///         "name": {
///             "type": "string",
///             "description": "A name for the certificate for user reference"
///         },
///         "matches": {
///             "type": "array",
///             "items": {
///                 "type": "string",
///                 "description": "An Url match pattern string"
///             },
///             "description": "A list of Url match pattern strings, to identify Urls this certificate can be used for."
///         },
///         "key": {
///             "type": "object",
///             "properties": {
///                 "src": {
///                     "description": "The path to file containing key for certificate, on the file system"
///                 }
///             },
///             "description": "An object containing path to file containing private key, on the file system"
///         },
///         "cert": {
///             "type": "object",
///             "properties": {
///                 "src": {
///                     "description": "The path to file containing key for certificate, on the file system"
///                 }
///             },
///             "description": "An object containing path to file certificate, on the file system"
///         },
///         "passphrase": {
///             "type": "string",
///             "description": "The passphrase for the certificate"
///         }
///     },
///     "type": "object",
///     "description": "A representation of an ssl certificate"
/// }
/// ```
library;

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
