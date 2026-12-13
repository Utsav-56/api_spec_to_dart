import 'exports.dart';
part 'body_security_login.freezed.dart';
part 'body_security_login.g.dart';

@freezed
@jsonSerializable
class BodySecurityLogin with _$BodySecurityLogin {
  const BodySecurityLogin({
    this.grantType,
    required this.username,
    required this.password,
    this.scope = '',
    this.clientId,
    this.clientSecret,
  });

  factory BodySecurityLogin.fromJson(Map<String, dynamic> json) =>
      _$BodySecurityLoginFromJson(json);

  /// grantType
  @JsonKey(name: BodySecurityLogin.grantTypeKey_)
  final String? grantType;

  /// username
  @JsonKey(name: BodySecurityLogin.usernameKey_)
  final String username;

  /// password
  @JsonKey(name: BodySecurityLogin.passwordKey_)
  final String password;

  /// scope
  @JsonKey(name: BodySecurityLogin.scopeKey_)
  final String scope;

  /// clientId
  @JsonKey(name: BodySecurityLogin.clientIdKey_)
  final String? clientId;

  /// clientSecret
  @JsonKey(name: BodySecurityLogin.clientSecretKey_)
  final String? clientSecret;

  static const String grantTypeKey_ = 'grant_type';

  static const String usernameKey_ = 'username';

  static const String passwordKey_ = 'password';

  static const String scopeKey_ = 'scope';

  static const String clientIdKey_ = 'client_id';

  static const String clientSecretKey_ = 'client_secret';

  Map<String, dynamic> toJson() => _$BodySecurityLoginToJson(this);
}

const _bodySecurityLoginSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BodySecurityLogin',
  'properties': {
    'grant_type': {
      'anyOf': [
        {'type': 'string', 'pattern': '^password\$'},
        {'type': 'null'},
      ],
    },
    'username': {'type': 'string'},
    'password': {'type': 'string'},
    'scope': {
      'type': ['string', 'null'],
      'default': '',
    },
    'client_id': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'client_secret': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
  'required': ['username', 'password'],
};

final class BodySecurityLoginValidator extends JsonValidator {
  BodySecurityLoginValidator._();

  static final instance = BodySecurityLoginValidator._();

  @override
  Map<String, dynamic> get rawSchema => _bodySecurityLoginSchema;
}

extension BodySecurityLoginValidation on BodySecurityLogin {
  List<ValidationError>? validate() {
    final result = BodySecurityLoginValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
