/// VersionModel
///
/// ```json
/// {
///     "properties": {
///         "version": {
///             "type": "string",
///             "pattern": "^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(?:-((?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$",
///             "title": "Version"
///         }
///     },
///     "type": "object",
///     "required": [
///         "version"
///     ],
///     "title": "VersionModel"
/// }
/// ```
library;

import 'exports.dart';
part 'version_model.freezed.dart';
part 'version_model.g.dart';

@freezed
@jsonSerializable
class VersionModel with _$VersionModel {
  const VersionModel({required this.version});

  factory VersionModel.fromJson(Map<String, dynamic> json) =>
      _$VersionModelFromJson(json);

  /// version
  @JsonKey(name: VersionModel.versionKey_)
  final String version;

  static const String versionKey_ = 'version';

  Map<String, dynamic> toJson() => _$VersionModelToJson(this);
}
