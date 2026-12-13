import 'exports.dart';
part 'postman_url_object_value_path_list_value_item_object_value.freezed.dart';
part 'postman_url_object_value_path_list_value_item_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanUrlObjectValuePathListValueItemObjectValue
    with _$PostmanUrlObjectValuePathListValueItemObjectValue {
  const PostmanUrlObjectValuePathListValueItemObjectValue({
    this.type,
    this.value,
  });

  factory PostmanUrlObjectValuePathListValueItemObjectValue.fromJson(
    Map<String, dynamic> json,
  ) => _$PostmanUrlObjectValuePathListValueItemObjectValueFromJson(json);

  /// type
  @JsonKey(name: PostmanUrlObjectValuePathListValueItemObjectValue.typeKey_)
  final String? type;

  /// value
  @JsonKey(name: PostmanUrlObjectValuePathListValueItemObjectValue.valueKey_)
  final String? value;

  static const String typeKey_ = 'type';

  static const String valueKey_ = 'value';

  Map<String, dynamic> toJson() =>
      _$PostmanUrlObjectValuePathListValueItemObjectValueToJson(this);
}

const _postmanUrlObjectValuePathListValueItemObjectValueSchema =
    <String, dynamic>{
      '\$schema': 'http://json-schema.org/draft-07/schema#',
      '\$id': 'PostmanUrlObjectValuePathListValueItemObjectValue',
      'type': 'object',
      'properties': {
        'type': {
          'type': ['string', 'null'],
        },
        'value': {
          'type': ['string', 'null'],
        },
      },
    };

final class PostmanUrlObjectValuePathListValueItemObjectValueValidator
    extends JsonValidator {
  PostmanUrlObjectValuePathListValueItemObjectValueValidator._();

  static final instance =
      PostmanUrlObjectValuePathListValueItemObjectValueValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _postmanUrlObjectValuePathListValueItemObjectValueSchema;
}

extension PostmanUrlObjectValuePathListValueItemObjectValueValidation
    on PostmanUrlObjectValuePathListValueItemObjectValue {
  List<ValidationError>? validate() {
    final result = PostmanUrlObjectValuePathListValueItemObjectValueValidator
        .instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
