/// BaseResponse_CategoryResponse_
///
/// ```json
/// {
///     "properties": {
///         "data": {
///             "$ref": "#/components/schemas/CategoryResponse"
///         },
///         "message": {
///             "type": "string",
///             "title": "Message"
///         },
///         "code": {
///             "type": "integer",
///             "title": "Code"
///         }
///     },
///     "type": "object",
///     "required": [
///         "data",
///         "message",
///         "code"
///     ],
///     "title": "BaseResponse[CategoryResponse]"
/// }
/// ```
library;

import 'exports.dart';
part 'base_response.freezed.dart';
part 'base_response.g.dart';

@Freezed(genericArgumentFactories: true)
@JsonSerializable(
  converters: jsonSerializableConverters,
  genericArgumentFactories: true,
  createFieldMap: true,
  explicitToJson: true,
)
class BaseResponse<T> with _$BaseResponse<T> {
  const BaseResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseResponseFromJson<T>(json, fromJsonT);

  /// data
  @JsonKey(name: BaseResponse.dataKey_)
  final T data;

  /// message
  @JsonKey(name: BaseResponse.messageKey_)
  final String message;

  /// code
  @JsonKey(name: BaseResponse.codeKey_)
  final int code;

  static const String dataKey_ = 'data';

  static const String messageKey_ = 'message';

  static const String codeKey_ = 'code';

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BaseResponseToJson<T>(this, toJsonT);
}
