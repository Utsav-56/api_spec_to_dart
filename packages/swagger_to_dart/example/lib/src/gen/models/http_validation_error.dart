/// HTTPValidationError
///
/// ```json
/// {
///     "properties": {
///         "detail": {
///             "type": "array",
///             "items": {
///                 "$ref": "#/components/schemas/ValidationError"
///             },
///             "title": "Detail"
///         }
///     },
///     "type": "object",
///     "title": "HTTPValidationError"
/// }
/// ```
library;

import 'exports.dart';
part 'http_validation_error.freezed.dart';
part 'http_validation_error.g.dart';

@freezed
@jsonSerializable
class HttpValidationError with _$HttpValidationError {
  const HttpValidationError({this.detail});

  factory HttpValidationError.fromJson(Map<String, dynamic> json) =>
      _$HttpValidationErrorFromJson(json);

  /// detail
  @JsonKey(name: HttpValidationError.detailKey_)
  final List<ValidationError>? detail;

  static const String detailKey_ = 'detail';

  Map<String, dynamic> toJson() => _$HttpValidationErrorToJson(this);
}
