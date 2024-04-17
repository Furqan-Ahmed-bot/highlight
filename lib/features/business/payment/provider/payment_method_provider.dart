import 'package:highlight/features/business/payment/state/business_payment_state.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/utils/utils.dart';

class BusinessPaymentMethodProvider
    extends StateNotifier<BusinessPaymentState> {
  BusinessPaymentMethodProvider()
      : super(
          BusinessPaymentState(
            paymentMethods: [
              const PaymentMethodModel(
                type: PaymentMethodType.applePay,
              ),
              const PaymentMethodModel(
                type: PaymentMethodType.googlePay,
              ),
              const PaymentMethodModel(
                type: PaymentMethodType.payPal,
              ),
              PaymentMethodModel(
                type: PaymentMethodType.card,
                card: CardDetail(
                    holderName: "Jhon Mark",
                    cardNumber: "5555555555554444 ",
                    expiry: DateTime(2026),
                    cvc: "123"),
              ),
            ],
          ),
        );

  void selectMethod(PaymentMethodModel paymentMethod) {
    state = state.copyWith(selectedPaymentMethod: paymentMethod);
  }

  void addCardMethod(BuildContext context,
      {required String holderName, cardNum, cvc, required DateTime expiry}) {
    try {
      List<PaymentMethodModel> _paymentMethods = [...state.paymentMethods];
      _paymentMethods.add(
        PaymentMethodModel(
          type: PaymentMethodType.card,
          card: CardDetail(
            holderName: holderName,
            cardNumber: cardNum,
            expiry: expiry,
            cvc: cvc,
          ),
        ),
      );
      state = state.copyWith(
        paymentMethods: _paymentMethods,
      );
      Navigator.pop(context);
    } on Exception {
      Utils.errorSnack(context: context, message: AppStrings.addCardError);
    }
  }

  void removeMethod(BuildContext context, PaymentMethodModel removeMethod) {
    try {
      List<PaymentMethodModel> _paymentMethods = [...state.paymentMethods];
      _paymentMethods.remove(removeMethod);
      state = state.copyWith(
        paymentMethods: _paymentMethods,
      );
      Navigator.pop(context);
    } on Exception {
      Utils.errorSnack(context: context, message: AppStrings.addCardError);
    }
  }
}

final AutoDisposeStateNotifierProvider<BusinessPaymentMethodProvider,
        BusinessPaymentState> businessPaymentMethodProvider =
    AutoDisposeStateNotifierProvider<BusinessPaymentMethodProvider,
        BusinessPaymentState>((ref) => BusinessPaymentMethodProvider());
