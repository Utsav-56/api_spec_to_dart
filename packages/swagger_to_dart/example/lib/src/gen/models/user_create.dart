/// UserCreate
///
/// ```json
/// {
///     "properties": {
///         "username": {
///             "type": "string",
///             "maxLength": 50,
///             "minLength": 3,
///             "description": "Username between 3-50 characters, alphanumeric with _ and -",
///             "pattern": "^[a-zA-Z0-9_-]+$",
///             "title": "Username"
///         },
///         "email": {
///             "type": "string",
///             "format": "email",
///             "description": "Valid email address",
///             "title": "Email"
///         },
///         "full_name": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "User's full name",
///             "title": "Full Name"
///         },
///         "password": {
///             "type": "string",
///             "minLength": 8,
///             "format": "password",
///             "description": "Password with minimum 8 characters",
///             "title": "Password"
///         }
///     },
///     "type": "object",
///     "required": [
///         "username",
///         "email",
///         "password"
///     ],
///     "title": "UserCreate"
/// }
/// ```
library;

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
