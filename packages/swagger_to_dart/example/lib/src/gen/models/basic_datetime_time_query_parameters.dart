import 'exports.dart';
part 'basic_datetime_time_query_parameters.freezed.dart';
part 'basic_datetime_time_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeTimeQueryParameters with _$BasicDatetimeTimeQueryParameters {
  const BasicDatetimeTimeQueryParameters({required this.t});

  factory BasicDatetimeTimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeTimeQueryParametersFromJson(json);

  /// t
  @JsonKey(name: BasicDatetimeTimeQueryParameters.tKey_)
  final TimeOfDay t;

  static const String tKey_ = 't';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeTimeQueryParametersToJson(this);
}

const _basicDatetimeTimeQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicDatetimeTimeQueryParameters',
  'type': 'object',
  'required': ['t'],
  'properties': {
    't': {'type': 'string', 'format': 'time'},
  },
};

final class BasicDatetimeTimeQueryParametersValidator extends JsonValidator {
  BasicDatetimeTimeQueryParametersValidator._();

  static final instance = BasicDatetimeTimeQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema => _basicDatetimeTimeQueryParametersSchema;
}

extension BasicDatetimeTimeQueryParametersValidation
    on BasicDatetimeTimeQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicDatetimeTimeQueryParametersValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
