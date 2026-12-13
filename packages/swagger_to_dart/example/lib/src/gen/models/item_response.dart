import 'exports.dart';
part 'item_response.freezed.dart';
part 'item_response.g.dart';

@freezed
@jsonSerializable
class ItemResponse with _$ItemResponse {
  const ItemResponse({required this.id, required this.name});

  factory ItemResponse.fromJson(Map<String, dynamic> json) =>
      _$ItemResponseFromJson(json);

  /// id
  @JsonKey(name: ItemResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: ItemResponse.nameKey_)
  final String name;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$ItemResponseToJson(this);
}

const _itemResponseSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ItemResponse',
  'properties': {
    'id': {'type': 'integer'},
    'name': {'type': 'string'},
  },
  'type': 'object',
  'required': ['id', 'name'],
};

final class ItemResponseValidator extends JsonValidator {
  ItemResponseValidator._();

  static final instance = ItemResponseValidator._();

  @override
  Map<String, dynamic> get rawSchema => _itemResponseSchema;
}

extension ItemResponseValidation on ItemResponse {
  List<ValidationError>? validate() {
    final result = ItemResponseValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
