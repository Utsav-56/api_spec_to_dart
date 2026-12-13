/// S3PathModel
///
/// ```json
/// {
///     "properties": {
///         "s3_path": {
///             "type": "string",
///             "pattern": "^s3://([^/]+)/(.*?([^/]+)/?)$",
///             "title": "S3 Path"
///         }
///     },
///     "type": "object",
///     "required": [
///         "s3_path"
///     ],
///     "title": "S3PathModel"
/// }
/// ```
library;

import 'exports.dart';
part 's3_path_model.freezed.dart';
part 's3_path_model.g.dart';

@freezed
@jsonSerializable
class S3PathModel with _$S3PathModel {
  const S3PathModel({required this.s3Path});

  factory S3PathModel.fromJson(Map<String, dynamic> json) =>
      _$S3PathModelFromJson(json);

  /// s3Path
  @JsonKey(name: S3PathModel.s3PathKey_)
  final String s3Path;

  static const String s3PathKey_ = 's3_path';

  Map<String, dynamic> toJson() => _$S3PathModelToJson(this);
}
