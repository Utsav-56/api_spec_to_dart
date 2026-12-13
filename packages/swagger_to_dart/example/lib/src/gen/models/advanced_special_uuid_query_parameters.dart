import 'exports.dart';
part 'advanced_special_uuid_query_parameters.freezed.dart';
part 'advanced_special_uuid_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialUuidQueryParameters
    with _$AdvancedSpecialUuidQueryParameters {
  const AdvancedSpecialUuidQueryParameters({required this.id});

  factory AdvancedSpecialUuidQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialUuidQueryParametersFromJson(json);

  /// id
  @JsonKey(name: AdvancedSpecialUuidQueryParameters.idKey_)
  final String id;

  static const String idKey_ = 'id';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialUuidQueryParametersToJson(this);
}

const _advancedSpecialUuidQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedSpecialUuidQueryParameters',
  'type': 'object',
  'required': ['id'],
  'properties': {
    'id': {'type': 'string', 'format': 'uuid'},
  },
};

final class AdvancedSpecialUuidQueryParametersValidator extends JsonValidator {
  AdvancedSpecialUuidQueryParametersValidator._();

  static final instance = AdvancedSpecialUuidQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedSpecialUuidQueryParametersSchema;
}

extension AdvancedSpecialUuidQueryParametersValidation
    on AdvancedSpecialUuidQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedSpecialUuidQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
