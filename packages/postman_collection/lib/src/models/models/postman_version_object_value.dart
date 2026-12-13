import 'exports.dart';
part 'postman_version_object_value.freezed.dart';
part 'postman_version_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanVersionObjectValue with _$PostmanVersionObjectValue {
  const PostmanVersionObjectValue({
    required this.major,
    required this.minor,
    required this.patch,
    this.identifier,
    this.meta,
  });

  factory PostmanVersionObjectValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanVersionObjectValueFromJson(json);

  /// major
  @JsonKey(name: PostmanVersionObjectValue.majorKey_)
  final int major;

  /// minor
  @JsonKey(name: PostmanVersionObjectValue.minorKey_)
  final int minor;

  /// patch
  @JsonKey(name: PostmanVersionObjectValue.patchKey_)
  final int patch;

  /// identifier
  @JsonKey(name: PostmanVersionObjectValue.identifierKey_)
  final String? identifier;

  /// meta
  @JsonKey(name: PostmanVersionObjectValue.metaKey_)
  final dynamic meta;

  static const String majorKey_ = 'major';

  static const String minorKey_ = 'minor';

  static const String patchKey_ = 'patch';

  static const String identifierKey_ = 'identifier';

  static const String metaKey_ = 'meta';

  Map<String, dynamic> toJson() => _$PostmanVersionObjectValueToJson(this);
}

const _postmanVersionObjectValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanVersionObjectValue',
  'type': 'object',
  'properties': {
    'major': {'minimum': 0, 'type': 'integer'},
    'minor': {'minimum': 0, 'type': 'integer'},
    'patch': {'minimum': 0, 'type': 'integer'},
    'identifier': {
      'type': ['string', 'null'],
      'maxLength': 10,
    },
    'meta': <String, dynamic>{},
  },
  'required': ['major', 'minor', 'patch'],
};

final class PostmanVersionObjectValueValidator extends JsonValidator {
  PostmanVersionObjectValueValidator._();

  static final instance = PostmanVersionObjectValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanVersionObjectValueSchema;
}

extension PostmanVersionObjectValueValidation on PostmanVersionObjectValue {
  List<ValidationError>? validate() {
    final result = PostmanVersionObjectValueValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
