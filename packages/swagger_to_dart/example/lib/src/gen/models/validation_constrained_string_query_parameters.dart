import 'exports.dart';
part 'validation_constrained_string_query_parameters.freezed.dart';
part 'validation_constrained_string_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationConstrainedStringQueryParameters
    with _$ValidationConstrainedStringQueryParameters {
  const ValidationConstrainedStringQueryParameters({required this.value});

  factory ValidationConstrainedStringQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationConstrainedStringQueryParametersFromJson(json);

  /// value
  @JsonKey(name: ValidationConstrainedStringQueryParameters.valueKey_)
  final String value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$ValidationConstrainedStringQueryParametersToJson(this);
}

const _validationConstrainedStringQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationConstrainedStringQueryParameters',
  'type': 'object',
  'required': ['value'],
  'properties': {
    'value': {
      'type': 'string',
      'minLength': 3,
      'maxLength': 50,
      'pattern': '^[a-zA-Z0-9_-]+\$',
    },
  },
};

final class ValidationConstrainedStringQueryParametersValidator
    extends JsonValidator {
  ValidationConstrainedStringQueryParametersValidator._();

  static final instance =
      ValidationConstrainedStringQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _validationConstrainedStringQueryParametersSchema;
}

extension ValidationConstrainedStringQueryParametersValidation
    on ValidationConstrainedStringQueryParameters {
  List<ValidationError>? validate() {
    final result = ValidationConstrainedStringQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
