import 'exports.dart';
part 'advanced_union_optional_query_parameters.freezed.dart';
part 'advanced_union_optional_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedUnionOptionalQueryParameters
    with _$AdvancedUnionOptionalQueryParameters {
  const AdvancedUnionOptionalQueryParameters({this.value});

  factory AdvancedUnionOptionalQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedUnionOptionalQueryParametersFromJson(json);

  /// value
  @JsonKey(name: AdvancedUnionOptionalQueryParameters.valueKey_)
  final String? value;

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$AdvancedUnionOptionalQueryParametersToJson(this);
}

const _advancedUnionOptionalQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedUnionOptionalQueryParameters',
  'type': 'object',
  'properties': {
    'value': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
};

final class AdvancedUnionOptionalQueryParametersValidator
    extends JsonValidator {
  AdvancedUnionOptionalQueryParametersValidator._();

  static final instance = AdvancedUnionOptionalQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedUnionOptionalQueryParametersSchema;
}

extension AdvancedUnionOptionalQueryParametersValidation
    on AdvancedUnionOptionalQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedUnionOptionalQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
