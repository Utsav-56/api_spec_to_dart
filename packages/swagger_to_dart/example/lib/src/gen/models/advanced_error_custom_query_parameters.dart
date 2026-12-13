import 'exports.dart';
part 'advanced_error_custom_query_parameters.freezed.dart';
part 'advanced_error_custom_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedErrorCustomQueryParameters
    with _$AdvancedErrorCustomQueryParameters {
  const AdvancedErrorCustomQueryParameters({required this.code});

  factory AdvancedErrorCustomQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedErrorCustomQueryParametersFromJson(json);

  /// code
  @JsonKey(name: AdvancedErrorCustomQueryParameters.codeKey_)
  final int code;

  static const String codeKey_ = 'code';

  Map<String, dynamic> toJson() =>
      _$AdvancedErrorCustomQueryParametersToJson(this);
}

const _advancedErrorCustomQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedErrorCustomQueryParameters',
  'type': 'object',
  'required': ['code'],
  'properties': {
    'code': {'type': 'integer'},
  },
};

final class AdvancedErrorCustomQueryParametersValidator extends JsonValidator {
  AdvancedErrorCustomQueryParametersValidator._();

  static final instance = AdvancedErrorCustomQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedErrorCustomQueryParametersSchema;
}

extension AdvancedErrorCustomQueryParametersValidation
    on AdvancedErrorCustomQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedErrorCustomQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
