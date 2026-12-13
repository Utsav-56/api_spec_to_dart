/// Body_files-form_basic
///
/// ```json
/// {
///     "properties": {
///         "username": {
///             "type": "string",
///             "description": "Username",
///             "title": "Username"
///         },
///         "password": {
///             "type": "string",
///             "description": "Password",
///             "title": "Password"
///         },
///         "remember": {
///             "type": "boolean",
///             "description": "Remember login",
///             "default": false,
///             "title": "Remember"
///         }
///     },
///     "type": "object",
///     "required": [
///         "username",
///         "password"
///     ],
///     "title": "Body_files-form_basic"
/// }
/// ```
library;

import 'exports.dart';
part 'body_files_form_basic.freezed.dart';
part 'body_files_form_basic.g.dart';

@freezed
@jsonSerializable
class BodyFilesFormBasic with _$BodyFilesFormBasic {
  const BodyFilesFormBasic({
    required this.username,
    required this.password,
    this.remember = false,
  });

  factory BodyFilesFormBasic.fromJson(Map<String, dynamic> json) =>
      _$BodyFilesFormBasicFromJson(json);

  /// username
  @JsonKey(name: BodyFilesFormBasic.usernameKey_)
  final String username;

  /// password
  @JsonKey(name: BodyFilesFormBasic.passwordKey_)
  final String password;

  /// remember
  @JsonKey(name: BodyFilesFormBasic.rememberKey_)
  final bool remember;

  static const String usernameKey_ = 'username';

  static const String passwordKey_ = 'password';

  static const String rememberKey_ = 'remember';

  Map<String, dynamic> toJson() => _$BodyFilesFormBasicToJson(this);
}
