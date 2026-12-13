import 'exports.dart';
part 'item_request_body.freezed.dart';
part 'item_request_body.g.dart';

@freezed
@jsonSerializable
class ItemRequestBody with _$ItemRequestBody {
  const ItemRequestBody({
    required this.name,
    required this.description,
    required this.price,
    this.tax,
  });

  factory ItemRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ItemRequestBodyFromJson(json);

  /// name
  @JsonKey(name: ItemRequestBody.nameKey_)
  final String name;

  /// description
  @JsonKey(name: ItemRequestBody.descriptionKey_)
  final String? description;

  /// price
  @JsonKey(name: ItemRequestBody.priceKey_)
  final double price;

  /// tax
  @JsonKey(name: ItemRequestBody.taxKey_)
  final double? tax;

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String priceKey_ = 'price';

  static const String taxKey_ = 'tax';

  Map<String, dynamic> toJson() => _$ItemRequestBodyToJson(this);
}

const _itemRequestBodySchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ItemRequestBody',
  'properties': {
    'name': {'type': 'string'},
    'description': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'price': {'type': 'number'},
    'tax': {
      'anyOf': [
        {'type': 'number'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
  'required': ['name', 'description', 'price'],
};

final class ItemRequestBodyValidator extends JsonValidator {
  ItemRequestBodyValidator._();

  static final instance = ItemRequestBodyValidator._();

  @override
  Map<String, dynamic> get rawSchema => _itemRequestBodySchema;
}

extension ItemRequestBodyValidation on ItemRequestBody {
  List<ValidationError>? validate() {
    final result = ItemRequestBodyValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
