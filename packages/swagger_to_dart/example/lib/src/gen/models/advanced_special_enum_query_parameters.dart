import 'exports.dart';
part 'advanced_special_enum_query_parameters.freezed.dart';
part 'advanced_special_enum_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialEnumQueryParameters
    with _$AdvancedSpecialEnumQueryParameters {
  const AdvancedSpecialEnumQueryParameters({this.level = UserLevel.basic});

  factory AdvancedSpecialEnumQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialEnumQueryParametersFromJson(json);

  /// level
  @JsonKey(name: AdvancedSpecialEnumQueryParameters.levelKey_)
  final UserLevel level;

  static const String levelKey_ = 'level';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialEnumQueryParametersToJson(this);
}

const _advancedSpecialEnumQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedSpecialEnumQueryParameters',
  'type': 'object',
  'properties': {
    'level': {
      'type': ['string', 'null'],
      'enum': ['basic', 'premium', 'admin', null],
      'default': 'basic',
    },
  },
};

final class AdvancedSpecialEnumQueryParametersValidator extends JsonValidator {
  AdvancedSpecialEnumQueryParametersValidator._();

  static final instance = AdvancedSpecialEnumQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedSpecialEnumQueryParametersSchema;
}

extension AdvancedSpecialEnumQueryParametersValidation
    on AdvancedSpecialEnumQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedSpecialEnumQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
