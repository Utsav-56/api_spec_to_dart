import 'exports.dart';
part 'app_router_generic_router_item_response.freezed.dart';
part 'app_router_generic_router_item_response.g.dart';

@freezed
@jsonSerializable
class AppRouterGenericRouterItemResponse
    with _$AppRouterGenericRouterItemResponse {
  const AppRouterGenericRouterItemResponse({
    required this.id,
    required this.name,
  });

  factory AppRouterGenericRouterItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AppRouterGenericRouterItemResponseFromJson(json);

  /// id
  @JsonKey(name: AppRouterGenericRouterItemResponse.idKey_)
  final int id;

  /// name
  @JsonKey(name: AppRouterGenericRouterItemResponse.nameKey_)
  final String name;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() =>
      _$AppRouterGenericRouterItemResponseToJson(this);
}

const _appRouterGenericRouterItemResponseSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'AppRouterGenericRouterItemResponse',
  'properties': {
    'id': {'type': 'integer'},
    'name': {'type': 'string'},
  },
  'type': 'object',
  'required': ['id', 'name'],
};

final class AppRouterGenericRouterItemResponseValidator extends JsonValidator {
  AppRouterGenericRouterItemResponseValidator._();

  static final instance = AppRouterGenericRouterItemResponseValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _appRouterGenericRouterItemResponseSchema;
}

extension AppRouterGenericRouterItemResponseValidation
    on AppRouterGenericRouterItemResponse {
  List<ValidationError>? validate() {
    final result = AppRouterGenericRouterItemResponseValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
