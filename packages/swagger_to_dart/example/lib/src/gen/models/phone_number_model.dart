import 'exports.dart';
part 'phone_number_model.freezed.dart';
part 'phone_number_model.g.dart';

@freezed
@jsonSerializable
class PhoneNumberModel with _$PhoneNumberModel {
  const PhoneNumberModel({required this.phone, required this.phone2});

  factory PhoneNumberModel.fromJson(Map<String, dynamic> json) =>
      _$PhoneNumberModelFromJson(json);

  /// phone
  @JsonKey(name: PhoneNumberModel.phoneKey_)
  final String phone;

  /// phone2
  @JsonKey(name: PhoneNumberModel.phone2Key_)
  final String phone2;

  static const String phoneKey_ = 'phone';

  static const String phone2Key_ = 'phone2';

  Map<String, dynamic> toJson() => _$PhoneNumberModelToJson(this);
}

const _phoneNumberModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PhoneNumberModel',
  'properties': {
    'phone': {'type': 'string', 'format': 'phone'},
    'phone2': {'type': 'string', 'format': 'phone'},
  },
  'type': 'object',
  'required': ['phone', 'phone2'],
};

final class PhoneNumberModelValidator extends JsonValidator {
  PhoneNumberModelValidator._();

  static final instance = PhoneNumberModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _phoneNumberModelSchema;
}

extension PhoneNumberModelValidation on PhoneNumberModel {
  List<ValidationError>? validate() {
    final result = PhoneNumberModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
