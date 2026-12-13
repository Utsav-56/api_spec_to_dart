/// PhoneNumberModel
///
/// ```json
/// {
///     "properties": {
///         "phone": {
///             "type": "string",
///             "format": "phone",
///             "title": "Phone"
///         },
///         "phone2": {
///             "type": "string",
///             "format": "phone",
///             "title": "Phone2"
///         }
///     },
///     "type": "object",
///     "required": [
///         "phone",
///         "phone2"
///     ],
///     "title": "PhoneNumberModel"
/// }
/// ```
library;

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
