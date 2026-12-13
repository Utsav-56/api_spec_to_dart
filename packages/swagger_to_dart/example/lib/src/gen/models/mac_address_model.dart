/// MACAddressModel
///
/// ```json
/// {
///     "properties": {
///         "mac_address": {
///             "type": "string",
///             "title": "Mac Address"
///         }
///     },
///     "type": "object",
///     "required": [
///         "mac_address"
///     ],
///     "title": "MACAddressModel"
/// }
/// ```
library;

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
