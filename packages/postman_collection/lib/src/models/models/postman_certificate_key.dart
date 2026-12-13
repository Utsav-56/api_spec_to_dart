/// PostmanCertificateKey
///
/// ```json
/// {
///     "properties": {
///         "src": {
///             "description": "The path to file containing key for certificate, on the file system"
///         }
///     },
///     "type": "object",
///     "description": "An object containing path to file containing private key, on the file system"
/// }
/// ```
library;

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
