import 'exports.dart';
part 'conditional_body.freezed.dart';
part 'conditional_body.g.dart';

@freezed
@jsonSerializable
class ConditionalBody with _$ConditionalBody {
  const ConditionalBody({this.itemId, this.itemName});

  factory ConditionalBody.fromJson(Map<String, dynamic> json) =>
      _$ConditionalBodyFromJson(json);

  /// itemId
  @JsonKey(name: ConditionalBody.itemIdKey_)
  final int? itemId;

  /// itemName
  @JsonKey(name: ConditionalBody.itemNameKey_)
  final String? itemName;

  static const String itemIdKey_ = 'item_id';

  static const String itemNameKey_ = 'item_name';

  Map<String, dynamic> toJson() => _$ConditionalBodyToJson(this);
}

const _conditionalBodySchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ConditionalBody',
  'properties': {
    'item_id': {
      'anyOf': [
        {'type': 'integer', 'exclusiveMinimum': 0.0},
        {'type': 'null'},
      ],
    },
    'item_name': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
};

final class ConditionalBodyValidator extends JsonValidator {
  ConditionalBodyValidator._();

  static final instance = ConditionalBodyValidator._();

  @override
  Map<String, dynamic> get rawSchema => _conditionalBodySchema;
}

extension ConditionalBodyValidation on ConditionalBody {
  List<ValidationError>? validate() {
    final result = ConditionalBodyValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
