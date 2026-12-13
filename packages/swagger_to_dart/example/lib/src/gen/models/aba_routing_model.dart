/// ABARoutingModel
///
/// ```json
/// {
///     "properties": {
///         "routing_number": {
///             "type": "string",
///             "maxLength": 9,
///             "minLength": 9,
///             "title": "Routing Number"
///         }
///     },
///     "type": "object",
///     "required": [
///         "routing_number"
///     ],
///     "title": "ABARoutingModel"
/// }
/// ```
library;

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
