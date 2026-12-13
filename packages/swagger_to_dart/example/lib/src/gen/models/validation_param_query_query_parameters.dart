import 'exports.dart';
part 'validation_param_query_query_parameters.freezed.dart';
part 'validation_param_query_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationParamQueryQueryParameters
    with _$ValidationParamQueryQueryParameters {
  const ValidationParamQueryQueryParameters({
    this.q,
    this.skip = 0,
    this.limit = 10,
  });

  factory ValidationParamQueryQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationParamQueryQueryParametersFromJson(json);

  /// q
  @JsonKey(name: ValidationParamQueryQueryParameters.qKey_)
  final String? q;

  /// skip
  @JsonKey(name: ValidationParamQueryQueryParameters.skipKey_)
  final int skip;

  /// limit
  @JsonKey(name: ValidationParamQueryQueryParameters.limitKey_)
  final int limit;

  static const String qKey_ = 'q';

  static const String skipKey_ = 'skip';

  static const String limitKey_ = 'limit';

  Map<String, dynamic> toJson() =>
      _$ValidationParamQueryQueryParametersToJson(this);
}

const _validationParamQueryQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationParamQueryQueryParameters',
  'type': 'object',
  'properties': {
    'q': {
      'anyOf': [
        {
          'type': 'string',
          'minLength': 3,
          'maxLength': 50,
          'pattern': '^[a-zA-Z0-9_-]+\$',
        },
        {'type': 'null'},
      ],
    },
    'skip': {
      'type': ['integer', 'null'],
      'minimum': 0,
      'default': 0,
    },
    'limit': {
      'type': ['integer', 'null'],
      'maximum': 100,
      'minimum': 1,
      'default': 10,
    },
  },
};

final class ValidationParamQueryQueryParametersValidator extends JsonValidator {
  ValidationParamQueryQueryParametersValidator._();

  static final instance = ValidationParamQueryQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _validationParamQueryQueryParametersSchema;
}

extension ValidationParamQueryQueryParametersValidation
    on ValidationParamQueryQueryParameters {
  List<ValidationError>? validate() {
    final result = ValidationParamQueryQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
