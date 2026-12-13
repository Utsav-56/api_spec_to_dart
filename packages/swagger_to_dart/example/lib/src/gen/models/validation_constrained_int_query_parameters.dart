import 'exports.dart';
part 'validation_constrained_int_query_parameters.freezed.dart';
part 'validation_constrained_int_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedIntQueryParameters
    with _$ValidationConstrainedIntQueryParameters {
  const ValidationConstrainedIntQueryParameters({required this.value});

  factory ValidationConstrainedIntQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedIntQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedIntQueryParameters.valueKey_)
  final int value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedIntQueryParametersToJson(this);
}

const _validationConstrainedIntQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationConstrainedIntQueryParameters',
  'type': 'object',
  'required': ['value'],
  'properties': {
    'value': {'type': 'integer', 'minimum': 0, 'exclusiveMaximum': 100},
  },
};

final class ValidationConstrainedIntQueryParametersValidator
    extends JsonValidator {
  ValidationConstrainedIntQueryParametersValidator._();

  static final instance = ValidationConstrainedIntQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _validationConstrainedIntQueryParametersSchema;
}

extension ValidationConstrainedIntQueryParametersValidation
    on ValidationConstrainedIntQueryParameters {
  List<ValidationError>? validate() {
    final result = ValidationConstrainedIntQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
