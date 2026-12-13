import 'exports.dart';
part 'user_create.freezed.dart';
part 'user_create.g.dart';

@freezed
@jsonSerializable
class UserCreate with _$UserCreate {
  const UserCreate({
    required this.username,
    required this.email,
    this.fullName,
    required this.password,
  });

  factory UserCreate.fromJson(Map<String, dynamic> json) =>
      _$UserCreateFromJson(json);

  /// username
  @JsonKey(name: UserCreate.usernameKey_)
  final String username;

  /// email
  @JsonKey(name: UserCreate.emailKey_)
  final String email;

  /// fullName
  @JsonKey(name: UserCreate.fullNameKey_)
  final String? fullName;

  /// password
  @JsonKey(name: UserCreate.passwordKey_)
  final String password;

  static const String usernameKey_ = 'username';

  static const String emailKey_ = 'email';

  static const String fullNameKey_ = 'full_name';

  static const String passwordKey_ = 'password';

  Map<String, dynamic> toJson() => _$UserCreateToJson(this);
}

const _userCreateSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'UserCreate',
  'properties': {
    'username': {
      'type': 'string',
      'maxLength': 50,
      'minLength': 3,
      'pattern': '^[a-zA-Z0-9_-]+\$',
    },
    'email': {'type': 'string', 'format': 'email'},
    'full_name': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'password': {
      'type': 'string',
      'minLength': 8,
      'format': 'password',
      'writeOnly': true,
    },
  },
  'type': 'object',
  'required': ['username', 'email', 'password'],
};

final class UserCreateValidator extends JsonValidator {
  UserCreateValidator._();

  static final instance = UserCreateValidator._();

  @override
  Map<String, dynamic> get rawSchema => _userCreateSchema;
}

extension UserCreateValidation on UserCreate {
  List<ValidationError>? validate() {
    final result = UserCreateValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
