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

const _paymentCardModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PaymentCardModel',
  'properties': {
    'card_number': {'type': 'string', 'maxLength': 19, 'minLength': 12},
    'card_brand': {
      'anyOf': [
        {
          'type': 'string',
          'enum': [
            'American Express',
            'Mastercard',
            'Visa',
            'Mir',
            'Maestro',
            'Discover',
            'Verve',
            'Dankort',
            'Troy',
            'UnionPay',
            'JCB',
            'other',
          ],
        },
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
  'required': ['card_number'],
};

final class PaymentCardModelValidator extends JsonValidator {
  PaymentCardModelValidator._();

  static final instance = PaymentCardModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _paymentCardModelSchema;
}

extension PaymentCardModelValidation on PaymentCardModel {
  List<ValidationError>? validate() {
    final result = PaymentCardModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
