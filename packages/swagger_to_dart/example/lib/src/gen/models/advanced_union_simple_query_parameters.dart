import 'exports.dart';
part 'advanced_union_simple_query_parameters.freezed.dart';
part 'advanced_union_simple_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionSimpleQueryParameters
    with _$AdvancedUnionSimpleQueryParameters {
  const AdvancedUnionSimpleQueryParameters({required this.value});

  factory AdvancedUnionSimpleQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionSimpleQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionSimpleQueryParameters.valueKey_)
  final dynamic value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionSimpleQueryParametersToJson(this);
}

const _advancedUnionSimpleQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedUnionSimpleQueryParameters',
  'type': 'object',
  'required': ['value'],
  'properties': {
    'value': {
      'anyOf': [
        {'type': 'integer'},
        {'type': 'string'},
        {'type': 'boolean'},
      ],
    },
  },
};

final class AdvancedUnionSimpleQueryParametersValidator extends JsonValidator {
  AdvancedUnionSimpleQueryParametersValidator._();

  static final instance = AdvancedUnionSimpleQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedUnionSimpleQueryParametersSchema;
}

extension AdvancedUnionSimpleQueryParametersValidation
    on AdvancedUnionSimpleQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedUnionSimpleQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
