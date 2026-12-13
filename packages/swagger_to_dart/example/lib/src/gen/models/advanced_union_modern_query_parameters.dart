import 'exports.dart';
part 'advanced_union_modern_query_parameters.freezed.dart';
part 'advanced_union_modern_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionModernQueryParameters
    with _$AdvancedUnionModernQueryParameters {
  const AdvancedUnionModernQueryParameters({this.value});

  factory AdvancedUnionModernQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionModernQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionModernQueryParameters.valueKey_)
  final dynamic value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionModernQueryParametersToJson(this);
}

const _advancedUnionModernQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedUnionModernQueryParameters',
  'type': 'object',
  'properties': {
    'value': {
      'anyOf': [
        {'type': 'integer'},
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
};

final class AdvancedUnionModernQueryParametersValidator extends JsonValidator {
  AdvancedUnionModernQueryParametersValidator._();

  static final instance = AdvancedUnionModernQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedUnionModernQueryParametersSchema;
}

extension AdvancedUnionModernQueryParametersValidation
    on AdvancedUnionModernQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedUnionModernQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
