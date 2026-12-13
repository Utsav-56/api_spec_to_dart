import 'exports.dart';
part 'postman_request_object_value_body_file.freezed.dart';
part 'postman_request_object_value_body_file.g.dart';

@freezed
@jsonSerializable
class PostmanRequestObjectValueBodyFile
    with _$PostmanRequestObjectValueBodyFile {
  const PostmanRequestObjectValueBodyFile({this.src, this.content});

  factory PostmanRequestObjectValueBodyFile.fromJson(
    Map<String, dynamic> json,
  ) => _$PostmanRequestObjectValueBodyFileFromJson(json);

  /// src
  @JsonKey(name: PostmanRequestObjectValueBodyFile.srcKey_)
  final String? src;

  /// content
  @JsonKey(name: PostmanRequestObjectValueBodyFile.contentKey_)
  final String? content;

  static const String srcKey_ = 'src';

  static const String contentKey_ = 'content';

  Map<String, dynamic> toJson() =>
      _$PostmanRequestObjectValueBodyFileToJson(this);
}

const _postmanRequestObjectValueBodyFileSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanRequestObjectValueBodyFile',
  'type': 'object',
  'properties': {
    'src': {
      'oneOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'content': {
      'type': ['string', 'null'],
    },
  },
};

final class PostmanRequestObjectValueBodyFileValidator extends JsonValidator {
  PostmanRequestObjectValueBodyFileValidator._();

  static final instance = PostmanRequestObjectValueBodyFileValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _postmanRequestObjectValueBodyFileSchema;
}

extension PostmanRequestObjectValueBodyFileValidation
    on PostmanRequestObjectValueBodyFile {
  List<ValidationError>? validate() {
    final result = PostmanRequestObjectValueBodyFileValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
