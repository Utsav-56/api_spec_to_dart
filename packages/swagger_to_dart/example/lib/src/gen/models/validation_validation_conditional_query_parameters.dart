import 'exports.dart';
part 'validation_validation_conditional_query_parameters.freezed.dart';
part 'validation_validation_conditional_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationValidationConditionalQueryParameters
    with _$ValidationValidationConditionalQueryParameters {
  const ValidationValidationConditionalQueryParameters({
    this.userId,
    this.username,
  });

  factory ValidationValidationConditionalQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationValidationConditionalQueryParametersFromJson(json);

  /// userId
  @JsonKey(name: ValidationValidationConditionalQueryParameters.userIdKey_)
  final int? userId;

  /// username
  @JsonKey(name: ValidationValidationConditionalQueryParameters.usernameKey_)
  final String? username;

  static const String userIdKey_ = 'user_id';

  static const String usernameKey_ = 'username';

  Map<String, dynamic> toJson() =>
      _$ValidationValidationConditionalQueryParametersToJson(this);
}

const _validationValidationConditionalQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationValidationConditionalQueryParameters',
  'type': 'object',
  'properties': {
    'user_id': {
      'anyOf': [
        {'type': 'integer', 'minimum': 1},
        {'type': 'null'},
      ],
    },
    'username': {
      'anyOf': [
        {'type': 'string', 'minLength': 3},
        {'type': 'null'},
      ],
    },
  },
};

final class ValidationValidationConditionalQueryParametersValidator
    extends JsonValidator {
  ValidationValidationConditionalQueryParametersValidator._();

  static final instance =
      ValidationValidationConditionalQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _validationValidationConditionalQueryParametersSchema;
}

extension ValidationValidationConditionalQueryParametersValidation
    on ValidationValidationConditionalQueryParameters {
  List<ValidationError>? validate() {
    final result = ValidationValidationConditionalQueryParametersValidator
        .instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
