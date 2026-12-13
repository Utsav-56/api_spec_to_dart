/// item-group
///
/// ```json
/// {
///     "properties": {
///         "name": {
///             "type": "string",
///             "description": "A folder's friendly name is defined by this field. You would want to set this field to a value that would allow you to easily identify this folder."
///         },
///         "description": {
///             "$ref": "#/components/schemas/description"
///         },
///         "variable": {
///             "$ref": "#/components/schemas/variable-list"
///         },
///         "item": {
///             "type": "array",
///             "items": {
///                 "anyOf": [
///                     {
///                         "$ref": "#/components/schemas/item"
///                     },
///                     {
///                         "$ref": "#/components/schemas/item-group"
///                     }
///                 ],
///                 "title": "Items"
///             },
///             "description": "Items are entities which contain an actual HTTP request, and sample responses attached to it. Folders may contain many items."
///         },
///         "event": {
///             "$ref": "#/components/schemas/event-list"
///         },
///         "auth": {
///             "oneOf": [
///                 {
///                     "type": "null"
///                 },
///                 {
///                     "$ref": "#/components/schemas/auth"
///                 }
///             ]
///         },
///         "protocolProfileBehavior": {
///             "$ref": "#/components/schemas/protocol-profile-behavior"
///         }
///     },
///     "type": "object",
///     "required": [
///         "item"
///     ],
///     "description": "One of the primary goals of Postman is to organize the development of APIs. To this end, it is necessary to be able to group requests together. This can be achived using 'Folders'. A folder just is an ordered set of requests."
/// }
/// ```
library;

import 'exports.dart';
part 'postman_item_group.freezed.dart';
part 'postman_item_group.g.dart';

@freezed
@jsonSerializable
class PostmanItemGroup with _$PostmanItemGroup {
  const PostmanItemGroup({
    this.name,
    this.description,
    this.variable,
    required this.item,
    this.event,
    this.auth,
    this.protocolProfileBehavior,
  });

  factory PostmanItemGroup.fromJson(Map<String, dynamic> json) =>
      _$PostmanItemGroupFromJson(json);

  /// name
  @JsonKey(name: PostmanItemGroup.nameKey_)
  final String? name;

  /// description
  @JsonKey(name: PostmanItemGroup.descriptionKey_)
  final PostmanDescription? description;

  /// variable
  @JsonKey(name: PostmanItemGroup.variableKey_)
  final PostmanVariableList? variable;

  /// item
  @JsonKey(name: PostmanItemGroup.itemKey_)
  final List<PostmanItems> item;

  /// event
  @JsonKey(name: PostmanItemGroup.eventKey_)
  final PostmanEventList? event;

  /// auth
  @JsonKey(name: PostmanItemGroup.authKey_)
  final PostmanAuth? auth;

  /// protocolProfileBehavior
  @JsonKey(name: PostmanItemGroup.protocolProfileBehaviorKey_)
  final PostmanProtocolProfileBehavior? protocolProfileBehavior;

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String variableKey_ = 'variable';

  static const String itemKey_ = 'item';

  static const String eventKey_ = 'event';

  static const String authKey_ = 'auth';

  static const String protocolProfileBehaviorKey_ = 'protocolProfileBehavior';

  Map<String, dynamic> toJson() => _$PostmanItemGroupToJson(this);
}
