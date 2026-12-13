/// User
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
///         "id": {
///             "type": "integer",
///             "description": "Unique user identifier",
///             "title": "Id"
///         },
///         "is_active": {
///             "type": "boolean",
///             "description": "User account status",
///             "default": true,
///             "title": "Is Active"
///         },
///         "created_at": {
///             "type": "string",
///             "format": "date-time",
///             "description": "Account creation timestamp",
///             "title": "Created At"
///         },
///         "location": {
///             "anyOf": [
///                 {
///                     "$ref": "#/components/schemas/Location"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "User's location information"
///         },
///         "tags": {
///             "type": "array",
///             "items": {
///                 "type": "string"
///             },
///             "description": "list of tags associated with the user",
///             "default": [],
///             "title": "Tags"
///         }
///     },
///     "type": "object",
///     "required": [
///         "username",
///         "email",
///         "id"
///     ],
///     "title": "User"
/// }
/// ```
library;

import 'exports.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
@jsonSerializable
class User with _$User {
  const User({
    required this.username,
    required this.email,
    this.fullName,
    required this.id,
    this.isActive = true,
    this.createdAt,
    this.location,
    this.tags = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// username
  @JsonKey(name: User.usernameKey_)
  final String username;

  /// email
  @JsonKey(name: User.emailKey_)
  final String email;

  /// fullName
  @JsonKey(name: User.fullNameKey_)
  final String? fullName;

  /// id
  @JsonKey(name: User.idKey_)
  final int id;

  /// isActive
  @JsonKey(name: User.isActiveKey_)
  final bool isActive;

  /// createdAt
  @JsonKey(name: User.createdAtKey_)
  final DateTime? createdAt;

  /// location
  @JsonKey(name: User.locationKey_)
  final Location? location;

  /// tags
  @JsonKey(name: User.tagsKey_)
  final List<String> tags;

  static const String usernameKey_ = 'username';

  static const String emailKey_ = 'email';

  static const String fullNameKey_ = 'full_name';

  static const String idKey_ = 'id';

  static const String isActiveKey_ = 'is_active';

  static const String createdAtKey_ = 'created_at';

  static const String locationKey_ = 'location';

  static const String tagsKey_ = 'tags';

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
