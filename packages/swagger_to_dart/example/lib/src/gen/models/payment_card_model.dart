/// PaymentCardModel
///
/// ```json
/// {
///     "properties": {
///         "card_number": {
///             "type": "string",
///             "maxLength": 19,
///             "minLength": 12,
///             "title": "Card Number"
///         },
///         "card_brand": {
///             "anyOf": [
///                 {
///                     "$ref": "#/components/schemas/PaymentCardBrand"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ]
///         }
///     },
///     "type": "object",
///     "required": [
///         "card_number"
///     ],
///     "title": "PaymentCardModel"
/// }
/// ```
library;

import 'exports.dart';
part 'payment_card_model.freezed.dart';
part 'payment_card_model.g.dart';

@freezed
@jsonSerializable
class PaymentCardModel with _$PaymentCardModel {
  const PaymentCardModel({required this.cardNumber, this.cardBrand});

  factory PaymentCardModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentCardModelFromJson(json);

  /// cardNumber
  @JsonKey(name: PaymentCardModel.cardNumberKey_)
  final String cardNumber;

  /// cardBrand
  @JsonKey(name: PaymentCardModel.cardBrandKey_)
  final PaymentCardBrand? cardBrand;

  static const String cardNumberKey_ = 'card_number';

  static const String cardBrandKey_ = 'card_brand';

  Map<String, dynamic> toJson() => _$PaymentCardModelToJson(this);
}
