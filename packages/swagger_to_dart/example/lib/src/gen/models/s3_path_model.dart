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

const _s3PathModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'S3PathModel',
  'properties': {
    's3_path': {'type': 'string', 'pattern': '^s3://([^/]+)/(.*?([^/]+)/?)\$'},
  },
  'type': 'object',
  'required': ['s3_path'],
};

final class S3PathModelValidator extends JsonValidator {
  S3PathModelValidator._();

  static final instance = S3PathModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _s3PathModelSchema;
}

extension S3PathModelValidation on S3PathModel {
  List<ValidationError>? validate() {
    final result = S3PathModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
