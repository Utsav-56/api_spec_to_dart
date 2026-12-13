import 'exports.dart';
part 'country_model.freezed.dart';
part 'country_model.g.dart';

@freezed
@jsonSerializable
class CountryModel with _$CountryModel {
  const CountryModel({this.alpha2, this.alpha3, this.numeric, this.shortName});

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);

  /// alpha2
  @JsonKey(name: CountryModel.alpha2Key_)
  final String? alpha2;

  /// alpha3
  @JsonKey(name: CountryModel.alpha3Key_)
  final String? alpha3;

  /// numeric
  @JsonKey(name: CountryModel.numericKey_)
  final String? numeric;

  /// shortName
  @JsonKey(name: CountryModel.shortNameKey_)
  final String? shortName;

  static const String alpha2Key_ = 'alpha2';

  static const String alpha3Key_ = 'alpha3';

  static const String numericKey_ = 'numeric';

  static const String shortNameKey_ = 'short_name';

  Map<String, dynamic> toJson() => _$CountryModelToJson(this);
}

const _countryModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'CountryModel',
  'properties': {
    'alpha2': {
      'anyOf': [
        {'type': 'string', 'pattern': '^\\w{2}\$'},
        {'type': 'null'},
      ],
    },
    'alpha3': {
      'anyOf': [
        {'type': 'string', 'pattern': '^\\w{3}\$'},
        {'type': 'null'},
      ],
    },
    'numeric': {
      'anyOf': [
        {'type': 'string', 'pattern': '^[0-9]{3}\$'},
        {'type': 'null'},
      ],
    },
    'short_name': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
};

final class CountryModelValidator extends JsonValidator {
  CountryModelValidator._();

  static final instance = CountryModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _countryModelSchema;
}

extension CountryModelValidation on CountryModel {
  List<ValidationError>? validate() {
    final result = CountryModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
