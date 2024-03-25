import 'package:highlight/model/card_detail_model.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:equatable/equatable.dart';

class PaymentMethodModel extends Equatable {
  const PaymentMethodModel({
    this.title,
    required this.type,
    this.card,
  });

  final String? title;
  final CardDetail? card;
  String get paymentTitle => type == PaymentMethodType.card && card != null
      ? HelperFuctions.formatCardNumber(card!.cardNumber)
      : getTitle(type);
  String get img => type == PaymentMethodType.card && card != null
      ? getCardImage(card!.type)
      : getCardImage(type);

  final PaymentMethodType type;

  @override
  List<Object?> get props => [
        title,
        type,
        card,
      ];
}

String getTitle(type) {
  switch (type) {
    case PaymentMethodType.applePay:
      return AppStrings.applePay;
    case PaymentMethodType.googlePay:
      return AppStrings.googlePay;
    case PaymentMethodType.payPal:
      return AppStrings.payPal;
    default:
      return '';
  }
}

String getCardImage(type) {
  switch (type) {
    case CardType.mastercard:
      return AppAssets.svg.masterCard;
    case CardType.visa:
      return AppAssets.svg.visaCard;
    case PaymentMethodType.applePay:
      return AppAssets.svg.applePay;
    case PaymentMethodType.googlePay:
      return AppAssets.svg.googlePay;
    case PaymentMethodType.payPal:
      return AppAssets.svg.payPal;
    default:
      return '';
  }
}
