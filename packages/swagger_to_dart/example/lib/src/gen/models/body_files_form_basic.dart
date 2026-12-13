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

const _bodyFilesFormBasicSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BodyFilesFormBasic',
  'properties': {
    'username': {'type': 'string'},
    'password': {'type': 'string'},
    'remember': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
  'type': 'object',
  'required': ['username', 'password'],
};

final class BodyFilesFormBasicValidator extends JsonValidator {
  BodyFilesFormBasicValidator._();

  static final instance = BodyFilesFormBasicValidator._();

  @override
  Map<String, dynamic> get rawSchema => _bodyFilesFormBasicSchema;
}

extension BodyFilesFormBasicValidation on BodyFilesFormBasic {
  List<ValidationError>? validate() {
    final result = BodyFilesFormBasicValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
