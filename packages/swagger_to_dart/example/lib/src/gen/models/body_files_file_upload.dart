/// Body_files-file_upload
///
/// ```json
/// {
///     "properties": {
///         "file": {
///             "type": "string",
///             "format": "binary",
///             "description": "File to upload",
///             "title": "File"
///         },
///         "description": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "File description",
///             "title": "Description"
///         }
///     },
///     "type": "object",
///     "required": [
///         "file"
///     ],
///     "title": "Body_files-file_upload"
/// }
/// ```
library;

import 'exports.dart';
part 'body_files_file_upload.freezed.dart';
part 'body_files_file_upload.g.dart';

@freezed
@jsonSerializable
class BodyFilesFileUpload with _$BodyFilesFileUpload {
  const BodyFilesFileUpload({required this.file, this.description});

  factory BodyFilesFileUpload.fromJson(Map<String, dynamic> json) =>
      _$BodyFilesFileUploadFromJson(json);

  /// file
  @JsonKey(name: BodyFilesFileUpload.fileKey_)
  final MultipartFile file;

  /// description
  @JsonKey(name: BodyFilesFileUpload.descriptionKey_)
  final String? description;

  static const String fileKey_ = 'file';

  static const String descriptionKey_ = 'description';

  Map<String, dynamic> toJson() => _$BodyFilesFileUploadToJson(this);
}
