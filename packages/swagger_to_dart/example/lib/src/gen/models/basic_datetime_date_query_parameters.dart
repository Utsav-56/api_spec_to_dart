import 'exports.dart';
part 'basic_datetime_date_query_parameters.freezed.dart';
part 'basic_datetime_date_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeDateQueryParameters with _$BasicDatetimeDateQueryParameters {
  const BasicDatetimeDateQueryParameters({required this.d});

  factory BasicDatetimeDateQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeDateQueryParametersFromJson(json);

  /// d
  @JsonKey(name: BasicDatetimeDateQueryParameters.dKey_)
  final DateTime d;

  static const String dKey_ = 'd';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeDateQueryParametersToJson(this);
}

const _basicDatetimeDateQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicDatetimeDateQueryParameters',
  'type': 'object',
  'required': ['d'],
  'properties': {
    'd': {'type': 'string', 'format': 'date'},
  },
};

final class BasicDatetimeDateQueryParametersValidator extends JsonValidator {
  BasicDatetimeDateQueryParametersValidator._();

  static final instance = BasicDatetimeDateQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema => _basicDatetimeDateQueryParametersSchema;
}

extension BasicDatetimeDateQueryParametersValidation
    on BasicDatetimeDateQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicDatetimeDateQueryParametersValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
