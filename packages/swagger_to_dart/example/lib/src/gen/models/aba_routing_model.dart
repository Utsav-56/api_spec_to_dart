import 'exports.dart';
part 'aba_routing_model.freezed.dart';
part 'aba_routing_model.g.dart';

@freezed
@jsonSerializable
class ABARoutingModel with _$ABARoutingModel {
  const ABARoutingModel({required this.routingNumber});

  factory ABARoutingModel.fromJson(Map<String, dynamic> json) =>
      _$ABARoutingModelFromJson(json);

  /// routingNumber
  @JsonKey(name: ABARoutingModel.routingNumberKey_)
  final String routingNumber;

  static const String routingNumberKey_ = 'routing_number';

  Map<String, dynamic> toJson() => _$ABARoutingModelToJson(this);
}

const _aBARoutingModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ABARoutingModel',
  'properties': {
    'routing_number': {'type': 'string', 'maxLength': 9, 'minLength': 9},
  },
  'type': 'object',
  'required': ['routing_number'],
};

final class ABARoutingModelValidator extends JsonValidator {
  ABARoutingModelValidator._();

  static final instance = ABARoutingModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _aBARoutingModelSchema;
}

extension ABARoutingModelValidation on ABARoutingModel {
  List<ValidationError>? validate() {
    final result = ABARoutingModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
