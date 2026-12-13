/// ValidationValidationConditionalQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "user_id": {
///             "anyOf": [
///                 {
///                     "type": "integer"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "User ID",
///             "title": "User Id"
///         },
///         "username": {
///             "anyOf": [
///                 {
///                     "type": "string",
///                     "minLength": 3
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Username",
///             "title": "Username"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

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
