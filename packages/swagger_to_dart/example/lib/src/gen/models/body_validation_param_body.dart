import 'exports.dart';
part 'body_validation_param_body.freezed.dart';
part 'body_validation_param_body.g.dart';

@freezed
@jsonSerializable
class BodyValidationParamBody with _$BodyValidationParamBody {
  const BodyValidationParamBody({required this.data, required this.importance});

  factory BodyValidationParamBody.fromJson(Map<String, dynamic> json) =>
      _$BodyValidationParamBodyFromJson(json);

  /// data
  @JsonKey(name: BodyValidationParamBody.dataKey_)
  final Map<String, dynamic> data;

  /// importance
  @JsonKey(name: BodyValidationParamBody.importanceKey_)
  final int importance;

  static const String dataKey_ = 'data';

  static const String importanceKey_ = 'importance';

  Map<String, dynamic> toJson() => _$BodyValidationParamBodyToJson(this);
}

const _bodyValidationParamBodySchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BodyValidationParamBody',
  'properties': {
    'data': {'additionalProperties': true, 'type': 'object'},
    'importance': {'type': 'integer', 'maximum': 10.0, 'minimum': 0.0},
  },
  'type': 'object',
  'required': ['data', 'importance'],
};

final class BodyValidationParamBodyValidator extends JsonValidator {
  BodyValidationParamBodyValidator._();

  static final instance = BodyValidationParamBodyValidator._();

  @override
  Map<String, dynamic> get rawSchema => _bodyValidationParamBodySchema;
}

extension BodyValidationParamBodyValidation on BodyValidationParamBody {
  List<ValidationError>? validate() {
    final result = BodyValidationParamBodyValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
