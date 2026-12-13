import 'exports.dart';
part 'advanced_depends_query_query_parameters.freezed.dart';
part 'advanced_depends_query_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedDependsQueryQueryParameters
    with _$AdvancedDependsQueryQueryParameters {
  const AdvancedDependsQueryQueryParameters({
    this.q,
    this.skip = 0,
    this.limit = 100,
  });

  factory AdvancedDependsQueryQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedDependsQueryQueryParametersFromJson(json);

  /// q
  @JsonKey(name: AdvancedDependsQueryQueryParameters.qKey_)
  final String? q;

  /// skip
  @JsonKey(name: AdvancedDependsQueryQueryParameters.skipKey_)
  final int skip;

  /// limit
  @JsonKey(name: AdvancedDependsQueryQueryParameters.limitKey_)
  final int limit;

  static const String qKey_ = 'q';

  static const String skipKey_ = 'skip';

  static const String limitKey_ = 'limit';

  Map<String, dynamic> toJson() =>
      _$AdvancedDependsQueryQueryParametersToJson(this);
}

const _advancedDependsQueryQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedDependsQueryQueryParameters',
  'type': 'object',
  'properties': {
    'q': {
      'anyOf': [
        {'type': 'string'},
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
      'maximum': 1000,
      'minimum': 1,
      'default': 100,
    },
  },
};

final class AdvancedDependsQueryQueryParametersValidator extends JsonValidator {
  AdvancedDependsQueryQueryParametersValidator._();

  static final instance = AdvancedDependsQueryQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedDependsQueryQueryParametersSchema;
}

extension AdvancedDependsQueryQueryParametersValidation
    on AdvancedDependsQueryQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedDependsQueryQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
