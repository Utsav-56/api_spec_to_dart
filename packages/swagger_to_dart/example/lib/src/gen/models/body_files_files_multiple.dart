/// Body_files-files_multiple
///
/// ```json
/// {
///     "properties": {
///         "files": {
///             "type": "array",
///             "items": {
///                 "type": "string",
///                 "format": "binary"
///             },
///             "description": "list of files to upload",
///             "title": "Files"
///         },
///         "notes": {
///             "type": "string",
///             "description": "Notes about the uploads",
///             "title": "Notes"
///         }
///     },
///     "type": "object",
///     "required": [
///         "files"
///     ],
///     "title": "Body_files-files_multiple"
/// }
/// ```
library;

import 'exports.dart';
part 'body_files_files_multiple.freezed.dart';
part 'body_files_files_multiple.g.dart';

@freezed
@jsonSerializable
class BodyFilesFilesMultiple with _$BodyFilesFilesMultiple {
  const BodyFilesFilesMultiple({required this.files, this.notes});

  factory BodyFilesFilesMultiple.fromJson(Map<String, dynamic> json) =>
      _$BodyFilesFilesMultipleFromJson(json);

  /// files
  @JsonKey(name: BodyFilesFilesMultiple.filesKey_)
  final List<MultipartFile> files;

  /// notes
  @JsonKey(name: BodyFilesFilesMultiple.notesKey_)
  final String? notes;

  static const String filesKey_ = 'files';

  static const String notesKey_ = 'notes';

  Map<String, dynamic> toJson() => _$BodyFilesFilesMultipleToJson(this);
}
