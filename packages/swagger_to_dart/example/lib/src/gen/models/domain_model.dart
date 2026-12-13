import 'exports.dart';
part 'domain_model.freezed.dart';
part 'domain_model.g.dart';

@freezed
@jsonSerializable
class DomainModel with _$DomainModel {
  const DomainModel({required this.domain});

  factory DomainModel.fromJson(Map<String, dynamic> json) =>
      _$DomainModelFromJson(json);

  /// domain
  @JsonKey(name: DomainModel.domainKey_)
  final String domain;

  static const String domainKey_ = 'domain';

  Map<String, dynamic> toJson() => _$DomainModelToJson(this);
}

const _domainModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'DomainModel',
  'properties': {
    'domain': {'type': 'string'},
  },
  'type': 'object',
  'required': ['domain'],
};

final class DomainModelValidator extends JsonValidator {
  DomainModelValidator._();

  static final instance = DomainModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _domainModelSchema;
}

extension DomainModelValidation on DomainModel {
  List<ValidationError>? validate() {
    final result = DomainModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
