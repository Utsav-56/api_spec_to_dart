import 'exports.dart';
part 'advanced_depends_class_query_parameters.freezed.dart';
part 'advanced_depends_class_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedDependsClassQueryParameters
    with _$AdvancedDependsClassQueryParameters {
  const AdvancedDependsClassQueryParameters({this.dbName = 'default'});

  factory AdvancedDependsClassQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedDependsClassQueryParametersFromJson(json);

  /// dbName
  @JsonKey(name: AdvancedDependsClassQueryParameters.dbNameKey_)
  final String dbName;

  static const String dbNameKey_ = 'db_name';

  Map<String, dynamic> toJson() =>
      _$AdvancedDependsClassQueryParametersToJson(this);
}

const _advancedDependsClassQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AdvancedDependsClassQueryParameters',
  'type': 'object',
  'properties': {
    'db_name': {
      'type': ['string', 'null'],
      'default': 'default',
    },
  },
};

final class AdvancedDependsClassQueryParametersValidator extends JsonValidator {
  AdvancedDependsClassQueryParametersValidator._();

  static final instance = AdvancedDependsClassQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _advancedDependsClassQueryParametersSchema;
}

extension AdvancedDependsClassQueryParametersValidation
    on AdvancedDependsClassQueryParameters {
  List<ValidationError>? validate() {
    final result = AdvancedDependsClassQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
