/// ULIDModel
///
/// ```json
/// {
///     "properties": {
///         "ulid": {
///             "anyOf": [
///                 {
///                     "type": "integer"
///                 },
///                 {
///                     "type": "string",
///                     "format": "binary"
///                 },
///                 {
///                     "type": "string"
///                 }
///             ],
///             "title": "Ulid"
///         }
///     },
///     "type": "object",
///     "required": [
///         "ulid"
///     ],
///     "title": "ULIDModel"
/// }
/// ```
library;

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
