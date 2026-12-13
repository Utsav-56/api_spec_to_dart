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

const _bodyFilesFilesMultipleSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BodyFilesFilesMultiple',
  'properties': {
    'files': {'type': 'boolean'},
    'notes': {
      'type': ['string', 'null'],
    },
  },
  'type': 'object',
  'required': ['files'],
};

final class BodyFilesFilesMultipleValidator extends JsonValidator {
  BodyFilesFilesMultipleValidator._();

  static final instance = BodyFilesFilesMultipleValidator._();

  @override
  Map<String, dynamic> get rawSchema => _bodyFilesFilesMultipleSchema;

  @override
  Set<String> get fileFields => const {'files'};
}

extension BodyFilesFilesMultipleValidation on BodyFilesFilesMultiple {
  List<ValidationError>? validate() {
    final result = BodyFilesFilesMultipleValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
