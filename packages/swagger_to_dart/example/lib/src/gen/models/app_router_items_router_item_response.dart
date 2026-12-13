import 'exports.dart';
part 'app_router_items_router_item_response.freezed.dart';
part 'app_router_items_router_item_response.g.dart';

@freezed
@jsonSerializable
class AppRouterItemsRouterItemResponse with _$AppRouterItemsRouterItemResponse {
  const AppRouterItemsRouterItemResponse({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.tax,
  });

  factory AppRouterItemsRouterItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AppRouterItemsRouterItemResponseFromJson(json);

  /// id
  @JsonKey(name: AppRouterItemsRouterItemResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: AppRouterItemsRouterItemResponse.nameKey_)
  final String name;

  /// description
  @JsonKey(name: AppRouterItemsRouterItemResponse.descriptionKey_)
  final String? description;

  /// price
  @JsonKey(name: AppRouterItemsRouterItemResponse.priceKey_)
  final double price;

  /// tax
  @JsonKey(name: AppRouterItemsRouterItemResponse.taxKey_)
  final double? tax;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String priceKey_ = 'price';

  static const String taxKey_ = 'tax';

  Map<String, dynamic> toJson() =>
      _$AppRouterItemsRouterItemResponseToJson(this);
}

const _appRouterItemsRouterItemResponseSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AppRouterItemsRouterItemResponse',
  'properties': {
    'id': {'type': 'integer'},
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
  'required': ['id', 'name', 'description', 'price'],
};

final class AppRouterItemsRouterItemResponseValidator extends JsonValidator {
  AppRouterItemsRouterItemResponseValidator._();

  static final instance = AppRouterItemsRouterItemResponseValidator._();

  @override
  Map<String, dynamic> get rawSchema => _appRouterItemsRouterItemResponseSchema;
}

extension AppRouterItemsRouterItemResponseValidation
    on AppRouterItemsRouterItemResponse {
  List<ValidationError>? validate() {
    final result = AppRouterItemsRouterItemResponseValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
