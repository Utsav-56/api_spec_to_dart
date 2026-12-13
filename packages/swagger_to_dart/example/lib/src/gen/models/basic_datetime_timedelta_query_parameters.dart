import 'exports.dart';
part 'basic_datetime_timedelta_query_parameters.freezed.dart';
part 'basic_datetime_timedelta_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeTimedeltaQueryParameters
    with _$BasicDatetimeTimedeltaQueryParameters {
  const BasicDatetimeTimedeltaQueryParameters({required this.td});

  factory BasicDatetimeTimedeltaQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeTimedeltaQueryParametersFromJson(json);

  /// td
  @JsonKey(name: BasicDatetimeTimedeltaQueryParameters.tdKey_)
  final TimeOfDay td;

  static const String tdKey_ = 'td';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeTimedeltaQueryParametersToJson(this);
}

const _basicDatetimeTimedeltaQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicDatetimeTimedeltaQueryParameters',
  'type': 'object',
  'required': ['td'],
  'properties': {
    'td': {'type': 'string', 'format': 'duration'},
  },
};

final class BasicDatetimeTimedeltaQueryParametersValidator
    extends JsonValidator {
  BasicDatetimeTimedeltaQueryParametersValidator._();

  static final instance = BasicDatetimeTimedeltaQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _basicDatetimeTimedeltaQueryParametersSchema;
}

extension BasicDatetimeTimedeltaQueryParametersValidation
    on BasicDatetimeTimedeltaQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicDatetimeTimedeltaQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
