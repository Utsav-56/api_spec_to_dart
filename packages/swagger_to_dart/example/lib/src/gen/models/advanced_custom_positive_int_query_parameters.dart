import 'exports.dart';
part 'advanced_custom_positive_int_query_parameters.freezed.dart';
part 'advanced_custom_positive_int_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedCustomPositiveIntQueryParameters
    with _$AdvancedCustomPositiveIntQueryParameters {
  const AdvancedCustomPositiveIntQueryParameters({
    required this.value,
    required this.value2,
  });

  factory AdvancedCustomPositiveIntQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedCustomPositiveIntQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedCustomPositiveIntQueryParameters.valueKey_)
  final int value;

  /// value2
  @JsonKey(name: AdvancedCustomPositiveIntQueryParameters.value2Key_)
  final int value2;

  static const String valueKey_ = 'value';

  static const String value2Key_ = 'value2';

  Map<String, dynamic> toJson() =>
      _$AdvancedCustomPositiveIntQueryParametersToJson(this);
}

const _advancedCustomPositiveIntQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedCustomPositiveIntQueryParameters',
  'type': 'object',
  'required': ['value', 'value2'],
  'properties': {
    'value': {'type': 'integer', 'exclusiveMinimum': 0},
    'value2': {'type': 'integer', 'exclusiveMaximum': 0},
  },
};

final class AdvancedCustomPositiveIntQueryParametersValidator
    extends JsonValidator {
  AdvancedCustomPositiveIntQueryParametersValidator._();

  static final instance = AdvancedCustomPositiveIntQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedCustomPositiveIntQueryParametersSchema;
}

extension AdvancedCustomPositiveIntQueryParametersValidation
    on AdvancedCustomPositiveIntQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedCustomPositiveIntQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
