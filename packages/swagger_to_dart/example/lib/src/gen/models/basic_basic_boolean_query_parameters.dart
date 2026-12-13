import 'exports.dart';
part 'basic_basic_boolean_query_parameters.freezed.dart';
part 'basic_basic_boolean_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicBasicBooleanQueryParameters with _$BasicBasicBooleanQueryParameters {
  const BasicBasicBooleanQueryParameters({this.flag = false});

  factory BasicBasicBooleanQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicBasicBooleanQueryParametersFromJson(json);

  /// flag
  @JsonKey(name: BasicBasicBooleanQueryParameters.flagKey_)
  final bool flag;

  static const String flagKey_ = 'flag';

  Map<String, dynamic> toJson() =>
      _$BasicBasicBooleanQueryParametersToJson(this);
}

const _basicBasicBooleanQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicBasicBooleanQueryParameters',
  'type': 'object',
  'properties': {
    'flag': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
};

final class BasicBasicBooleanQueryParametersValidator extends JsonValidator {
  BasicBasicBooleanQueryParametersValidator._();

  static final instance = BasicBasicBooleanQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema => _basicBasicBooleanQueryParametersSchema;
}

extension BasicBasicBooleanQueryParametersValidation
    on BasicBasicBooleanQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicBasicBooleanQueryParametersValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
