import 'exports.dart';
part 'validation_constrained_float_query_parameters.freezed.dart';
part 'validation_constrained_float_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedFloatQueryParameters
    with _$ValidationConstrainedFloatQueryParameters {
  const ValidationConstrainedFloatQueryParameters({required this.value});

  factory ValidationConstrainedFloatQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedFloatQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedFloatQueryParameters.valueKey_)
  final double value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedFloatQueryParametersToJson(this);
}

const _validationConstrainedFloatQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationConstrainedFloatQueryParameters',
  'type': 'object',
  'required': ['value'],
  'properties': {
    'value': {'type': 'number', 'maximum': 1.0, 'minimum': 0.0},
  },
};

final class ValidationConstrainedFloatQueryParametersValidator
    extends JsonValidator {
  ValidationConstrainedFloatQueryParametersValidator._();

  static final instance =
      ValidationConstrainedFloatQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _validationConstrainedFloatQueryParametersSchema;
}

extension ValidationConstrainedFloatQueryParametersValidation
    on ValidationConstrainedFloatQueryParameters {
  List<ValidationError>? validate() {
    final result = ValidationConstrainedFloatQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
