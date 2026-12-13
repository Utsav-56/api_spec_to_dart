import 'exports.dart';
part 'basic_datetime_datetime_query_parameters.freezed.dart';
part 'basic_datetime_datetime_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeDatetimeQueryParameters
    with _$BasicDatetimeDatetimeQueryParameters {
  const BasicDatetimeDatetimeQueryParameters({required this.dt});

  factory BasicDatetimeDatetimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeDatetimeQueryParametersFromJson(json);

  /// dt
  @JsonKey(name: BasicDatetimeDatetimeQueryParameters.dtKey_)
  final DateTime dt;

  static const String dtKey_ = 'dt';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeDatetimeQueryParametersToJson(this);
}

const _basicDatetimeDatetimeQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicDatetimeDatetimeQueryParameters',
  'type': 'object',
  'required': ['dt'],
  'properties': {
    'dt': {'type': 'string', 'format': 'date-time'},
  },
};

final class BasicDatetimeDatetimeQueryParametersValidator
    extends JsonValidator {
  BasicDatetimeDatetimeQueryParametersValidator._();

  static final instance = BasicDatetimeDatetimeQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _basicDatetimeDatetimeQueryParametersSchema;
}

extension BasicDatetimeDatetimeQueryParametersValidation
    on BasicDatetimeDatetimeQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicDatetimeDatetimeQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
