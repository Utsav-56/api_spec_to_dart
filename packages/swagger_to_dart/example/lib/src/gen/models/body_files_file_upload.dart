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

const _bodyFilesFileUploadSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BodyFilesFileUpload',
  'properties': {
    'file': {'type': 'boolean'},
    'description': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
  'required': ['file'],
};

final class BodyFilesFileUploadValidator extends JsonValidator {
  BodyFilesFileUploadValidator._();

  static final instance = BodyFilesFileUploadValidator._();

  @override
  Map<String, dynamic> get rawSchema => _bodyFilesFileUploadSchema;

  @override
  Set<String> get fileFields => const {'file'};
}

extension BodyFilesFileUploadValidation on BodyFilesFileUpload {
  List<ValidationError>? validate() {
    final result = BodyFilesFileUploadValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
