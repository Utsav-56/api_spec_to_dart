import 'exports.dart';
part 'advanced_special_literal_query_parameters.freezed.dart';
part 'advanced_special_literal_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialLiteralQueryParameters
    with _$AdvancedSpecialLiteralQueryParameters {
  const AdvancedSpecialLiteralQueryParameters({this.mode = Mode.system});

  factory AdvancedSpecialLiteralQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialLiteralQueryParametersFromJson(json);

  /// mode
  @JsonKey(name: AdvancedSpecialLiteralQueryParameters.modeKey_)
  final Mode mode;

  static const String modeKey_ = 'mode';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialLiteralQueryParametersToJson(this);
}

const _advancedSpecialLiteralQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedSpecialLiteralQueryParameters',
  'type': 'object',
  'properties': {
    'mode': {
      'enum': ['light', 'dark', 'system', null],
      'type': ['string', 'null'],
      'default': 'system',
    },
  },
};

final class AdvancedSpecialLiteralQueryParametersValidator
    extends JsonValidator {
  AdvancedSpecialLiteralQueryParametersValidator._();

  static final instance = AdvancedSpecialLiteralQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedSpecialLiteralQueryParametersSchema;
}

extension AdvancedSpecialLiteralQueryParametersValidation
    on AdvancedSpecialLiteralQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedSpecialLiteralQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
