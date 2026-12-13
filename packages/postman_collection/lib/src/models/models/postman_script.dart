/// script
///
/// ```json
/// {
///     "properties": {
///         "id": {
///             "type": "string",
///             "description": "A unique, user defined identifier that can  be used to refer to this script from requests."
///         },
///         "type": {
///             "type": "string",
///             "description": "Type of the script. E.g: 'text/javascript'"
///         },
///         "exec": {
///             "oneOf": [
///                 {
///                     "type": "array",
///                     "items": {
///                         "type": "string"
///                     },
///                     "description": "This is an array of strings, where each line represents a single line of code. Having lines separate makes it possible to easily track changes made to scripts."
///                 },
///                 {
///                     "type": "string"
///                 }
///             ]
///         },
///         "src": {
///             "$ref": "#/components/schemas/url"
///         },
///         "name": {
///             "type": "string",
///             "description": "Script name"
///         }
///     },
///     "type": "object",
///     "description": "A script is a snippet of Javascript code that can be used to to perform setup or teardown operations on a particular response."
/// }
/// ```
library;

import 'exports.dart';
part 'postman_script.freezed.dart';
part 'postman_script.g.dart';

@freezed
@jsonSerializable
class PostmanScript with _$PostmanScript {
  const PostmanScript({this.id, this.type, this.exec, this.src, this.name});

  factory PostmanScript.fromJson(Map<String, dynamic> json) =>
      _$PostmanScriptFromJson(json);

  /// id
  @JsonKey(name: PostmanScript.idKey_)
  final String? id;

  /// type
  @JsonKey(name: PostmanScript.typeKey_)
  final String? type;

  /// exec
  @JsonKey(name: PostmanScript.execKey_)
  final PostmanScriptExec? exec;

  /// src
  @JsonKey(name: PostmanScript.srcKey_)
  final PostmanUrl? src;

  /// name
  @JsonKey(name: PostmanScript.nameKey_)
  final String? name;

  static const String idKey_ = 'id';

  static const String typeKey_ = 'type';

  static const String execKey_ = 'exec';

  static const String srcKey_ = 'src';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$PostmanScriptToJson(this);
}
