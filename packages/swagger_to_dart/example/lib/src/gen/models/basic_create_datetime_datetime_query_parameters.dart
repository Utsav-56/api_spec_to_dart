import 'exports.dart';
part 'basic_create_datetime_datetime_query_parameters.freezed.dart';
part 'basic_create_datetime_datetime_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicCreateDatetimeDatetimeQueryParameters
    with _$BasicCreateDatetimeDatetimeQueryParameters {
  const BasicCreateDatetimeDatetimeQueryParameters({required this.dt});

  factory BasicCreateDatetimeDatetimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicCreateDatetimeDatetimeQueryParametersFromJson(json);

  /// dt
  @JsonKey(name: BasicCreateDatetimeDatetimeQueryParameters.dtKey_)
  final DateTime dt;

  static const String dtKey_ = 'dt';

  Map<String, dynamic> toJson() =>
      _$BasicCreateDatetimeDatetimeQueryParametersToJson(this);
}

const _basicCreateDatetimeDatetimeQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicCreateDatetimeDatetimeQueryParameters',
  'type': 'object',
  'required': ['dt'],
  'properties': {
    'dt': {'type': 'string', 'format': 'date-time'},
  },
};

final class BasicCreateDatetimeDatetimeQueryParametersValidator
    extends JsonValidator {
  BasicCreateDatetimeDatetimeQueryParametersValidator._();

  static final instance =
      BasicCreateDatetimeDatetimeQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _basicCreateDatetimeDatetimeQueryParametersSchema;
}

extension BasicCreateDatetimeDatetimeQueryParametersValidation
    on BasicCreateDatetimeDatetimeQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicCreateDatetimeDatetimeQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
