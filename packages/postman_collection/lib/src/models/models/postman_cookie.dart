import 'exports.dart';
part 'postman_cookie.freezed.dart';
part 'postman_cookie.g.dart';

@freezed
@jsonSerializable
class PostmanCookie with _$PostmanCookie {
  const PostmanCookie({
    required this.domain,
    this.expires,
    this.maxAge,
    this.hostOnly,
    this.httpOnly,
    this.name,
    required this.path,
    this.secure,
    this.session,
    this.value,
    this.extensions,
  });

  factory PostmanCookie.fromJson(Map<String, dynamic> json) =>
      _$PostmanCookieFromJson(json);

  /// domain
  @JsonKey(name: PostmanCookie.domainKey_)
  final String domain;

  /// expires
  @JsonKey(name: PostmanCookie.expiresKey_)
  final String? expires;

  /// maxAge
  @JsonKey(name: PostmanCookie.maxAgeKey_)
  final String? maxAge;

  /// hostOnly
  @JsonKey(name: PostmanCookie.hostOnlyKey_)
  final bool? hostOnly;

  /// httpOnly
  @JsonKey(name: PostmanCookie.httpOnlyKey_)
  final bool? httpOnly;

  /// name
  @JsonKey(name: PostmanCookie.nameKey_)
  final String? name;

  /// path
  @JsonKey(name: PostmanCookie.pathKey_)
  final String path;

  /// secure
  @JsonKey(name: PostmanCookie.secureKey_)
  final bool? secure;

  /// session
  @JsonKey(name: PostmanCookie.sessionKey_)
  final bool? session;

  /// value
  @JsonKey(name: PostmanCookie.valueKey_)
  final String? value;

  /// extensions
  @JsonKey(name: PostmanCookie.extensionsKey_)
  final List<dynamic>? extensions;

  static const String domainKey_ = 'domain';

  static const String expiresKey_ = 'expires';

  static const String maxAgeKey_ = 'maxAge';

  static const String hostOnlyKey_ = 'hostOnly';

  static const String httpOnlyKey_ = 'httpOnly';

  static const String nameKey_ = 'name';

  static const String pathKey_ = 'path';

  static const String secureKey_ = 'secure';

  static const String sessionKey_ = 'session';

  static const String valueKey_ = 'value';

  static const String extensionsKey_ = 'extensions';

  Map<String, dynamic> toJson() => _$PostmanCookieToJson(this);
}

const _postmanCookieSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanCookie',
  'type': 'object',
  'properties': {
    'domain': {'type': 'string'},
    'expires': {
      'type': ['string', 'null'],
    },
    'maxAge': {
      'type': ['string', 'null'],
    },
    'hostOnly': {
      'type': ['boolean', 'null'],
    },
    'httpOnly': {
      'type': ['boolean', 'null'],
    },
    'name': {
      'type': ['string', 'null'],
    },
    'path': {'type': 'string'},
    'secure': {
      'type': ['boolean', 'null'],
    },
    'session': {
      'type': ['boolean', 'null'],
    },
    'value': {
      'type': ['string', 'null'],
    },
    'extensions': {
      'type': ['array', 'null'],
    },
  },
  'required': ['domain', 'path'],
};

final class PostmanCookieValidator extends JsonValidator {
  PostmanCookieValidator._();

  static final instance = PostmanCookieValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanCookieSchema;
}

extension PostmanCookieValidation on PostmanCookie {
  List<ValidationError>? validate() {
    final result = PostmanCookieValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
