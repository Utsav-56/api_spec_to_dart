import 'exports.dart';
part 'mac_address_model.freezed.dart';
part 'mac_address_model.g.dart';

@freezed
@jsonSerializable
class MACAddressModel with _$MACAddressModel {
  const MACAddressModel({required this.macAddress});

  factory MACAddressModel.fromJson(Map<String, dynamic> json) =>
      _$MACAddressModelFromJson(json);

  /// macAddress
  @JsonKey(name: MACAddressModel.macAddressKey_)
  final String macAddress;

  static const String macAddressKey_ = 'mac_address';

  Map<String, dynamic> toJson() => _$MACAddressModelToJson(this);
}

const _mACAddressModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'MACAddressModel',
  'properties': {
    'mac_address': {'type': 'string'},
  },
  'type': 'object',
  'required': ['mac_address'],
};

final class MACAddressModelValidator extends JsonValidator {
  MACAddressModelValidator._();

  static final instance = MACAddressModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _mACAddressModelSchema;
}

extension MACAddressModelValidation on MACAddressModel {
  List<ValidationError>? validate() {
    final result = MACAddressModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
