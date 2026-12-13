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

const _userSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'User',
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
    'id': {'type': 'integer', 'exclusiveMinimum': 0.0},
    'is_active': {
      'type': ['boolean', 'null'],
      'default': true,
    },
    'created_at': {
      'type': ['string', 'null'],
      'format': 'date-time',
    },
    'location': {
      'anyOf': [
        {
          'properties': {
            'lat': {'type': 'number', 'maximum': 90.0, 'minimum': -90.0},
            'lng': {'type': 'number', 'maximum': 180.0, 'minimum': -180.0},
            'name': {
              'anyOf': [
                {'type': 'string'},
                {'type': 'null'},
              ],
            },
          },
          'type': 'object',
          'required': ['lat', 'lng'],
        },
        {'type': 'null'},
      ],
    },
    'tags': {
      'items': {'type': 'string'},
      'type': ['array', 'null'],
      'default': [],
    },
  },
  'type': 'object',
  'required': ['username', 'email', 'id'],
};

final class UserValidator extends JsonValidator {
  UserValidator._();

  static final instance = UserValidator._();

  @override
  Map<String, dynamic> get rawSchema => _userSchema;
}

extension UserValidation on User {
  List<ValidationError>? validate() {
    final result = UserValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
