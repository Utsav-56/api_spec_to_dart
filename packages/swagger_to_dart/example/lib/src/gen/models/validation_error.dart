/// ValidationError
///
/// ```json
/// {
///     "properties": {
///         "loc": {
///             "type": "array",
///             "items": {
///                 "anyOf": [
///                     {
///                         "type": "string"
///                     },
///                     {
///                         "type": "integer"
///                     }
///                 ]
///             },
///             "title": "Location"
///         },
///         "msg": {
///             "type": "string",
///             "title": "Message"
///         },
///         "type": {
///             "type": "string",
///             "title": "Error Type"
///         }
///     },
///     "type": "object",
///     "required": [
///         "loc",
///         "msg",
///         "type"
///     ],
///     "title": "ValidationError"
/// }
/// ```
library;

import 'exports.dart';
part 'validation_error.freezed.dart';
part 'validation_error.g.dart';

@freezed
@jsonSerializable
class ValidationError with _$ValidationError {
  const ValidationError({
    required this.loc,
    required this.msg,
    required this.type,
  });

  factory ValidationError.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorFromJson(json);

  /// loc
  @JsonKey(name: ValidationError.locKey_)
  final List<dynamic> loc;

  /// msg
  @JsonKey(name: ValidationError.msgKey_)
  final String msg;

  /// type
  @JsonKey(name: ValidationError.typeKey_)
  final String type;

  static const String locKey_ = 'loc';

  static const String msgKey_ = 'msg';

  static const String typeKey_ = 'type';

  Map<String, dynamic> toJson() => _$ValidationErrorToJson(this);
}
