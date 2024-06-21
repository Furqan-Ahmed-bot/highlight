import 'package:equatable/equatable.dart';
import 'package:highlight/resources/app_enum.dart';

class CardDetail extends Equatable {
  
  final String holderName;
  final String cardNumber;
  final DateTime expiry;
  final String cvc;
  CardType get type => detectCardType(cardNumber);
  const CardDetail(
      {
      required this.holderName,
      required this.cardNumber,
      required this.expiry,
      required this.cvc
      });

  @override
  List<Object?> get props => [
        holderName,
        cardNumber,
        expiry,
        cvc,
      ];
}


CardType detectCardType(String cardNumber) {
  // Remove any non-digit characters from the card number
  String cleanNumber = cardNumber.replaceAll(RegExp(r'\D'), '');

  if (cleanNumber.startsWith('4')) {
    return CardType.visa;
  } else if (RegExp(r'^5[1-5]').hasMatch(cleanNumber)) {
    return CardType.mastercard;
  } else {
    return CardType.other;
  }
}

