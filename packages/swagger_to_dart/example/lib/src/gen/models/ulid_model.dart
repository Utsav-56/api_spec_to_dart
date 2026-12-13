import 'exports.dart';
part 'ulid_model.freezed.dart';
part 'ulid_model.g.dart';

@freezed
@jsonSerializable
class UlidModel with _$UlidModel {
  const UlidModel({required this.ulid});

  factory UlidModel.fromJson(Map<String, dynamic> json) =>
      _$UlidModelFromJson(json);

  /// ulid
  @JsonKey(name: UlidModel.ulidKey_)
  final dynamic ulid;

  static const String ulidKey_ = 'ulid';

  Map<String, dynamic> toJson() => _$UlidModelToJson(this);
}

const _ulidModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'UlidModel',
  'properties': {
    'ulid': {
      'anyOf': [
        {'type': 'integer'},
        {'type': 'string', 'format': 'binary'},
        {'type': 'string'},
      ],
    },
  },
  'type': 'object',
  'required': ['ulid'],
};

final class UlidModelValidator extends JsonValidator {
  UlidModelValidator._();

  static final instance = UlidModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _ulidModelSchema;
}

extension UlidModelValidation on UlidModel {
  List<ValidationError>? validate() {
    final result = UlidModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
