/// cookie
///
/// ```json
/// {
///     "properties": {
///         "domain": {
///             "type": "string",
///             "description": "The domain for which this cookie is valid."
///         },
///         "expires": {
///             "type": "string",
///             "description": "When the cookie expires.",
///             "nullable": true
///         },
///         "maxAge": {
///             "type": "string"
///         },
///         "hostOnly": {
///             "type": "boolean",
///             "description": "True if the cookie is a host-only cookie. (i.e. a request's URL domain must exactly match the domain of the cookie)."
///         },
///         "httpOnly": {
///             "type": "boolean",
///             "description": "Indicates if this cookie is HTTP Only. (if True, the cookie is inaccessible to client-side scripts)"
///         },
///         "name": {
///             "type": "string",
///             "description": "This is the name of the Cookie."
///         },
///         "path": {
///             "type": "string",
///             "description": "The path associated with the Cookie."
///         },
///         "secure": {
///             "type": "boolean",
///             "description": "Indicates if the 'secure' flag is set on the Cookie, meaning that it is transmitted over secure connections only. (typically HTTPS)"
///         },
///         "session": {
///             "type": "boolean",
///             "description": "True if the cookie is a session cookie."
///         },
///         "value": {
///             "type": "string",
///             "description": "The value of the Cookie."
///         },
///         "extensions": {
///             "type": "array",
///             "description": "Custom attributes for a cookie go here, such as the [Priority Field](https://code.google.com/p/chromium/issues/detail?id=232693)"
///         }
///     },
///     "type": "object",
///     "required": [
///         "domain",
///         "path"
///     ],
///     "description": "A Cookie, that follows the [Google Chrome format](https://developer.chrome.com/extensions/cookies)"
/// }
/// ```
library;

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
