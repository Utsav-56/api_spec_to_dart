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
  final List<ValidationError2>? detail;

  static const String detailKey_ = 'detail';

  Map<String, dynamic> toJson() => _$HttpValidationErrorToJson(this);
}

const _httpValidationErrorSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'HttpValidationError',
  'properties': {
    'detail': {
      'items': {
        'properties': {
          'loc': {
            'items': {
              'anyOf': [
                {'type': 'string'},
                {'type': 'integer'},
              ],
            },
            'type': 'array',
          },
          'msg': {'type': 'string'},
          'type': {'type': 'string'},
        },
        'type': 'object',
        'required': ['loc', 'msg', 'type'],
      },
      'type': ['array', 'null'],
    },
  },
  'type': 'object',
};

final class HttpValidationErrorValidator extends JsonValidator {
  HttpValidationErrorValidator._();

  static final instance = HttpValidationErrorValidator._();

  @override
  Map<String, dynamic> get rawSchema => _httpValidationErrorSchema;
}

extension HttpValidationErrorValidation on HttpValidationError {
  List<ValidationError>? validate() {
    final result = HttpValidationErrorValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
