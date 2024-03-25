// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/payment_method_model.dart';

class BusinessPaymentState {
  final PaymentMethodModel? selectedPaymentMethod;
  final List<PaymentMethodModel> paymentMethods;

  BusinessPaymentState(
      {this.selectedPaymentMethod, required this.paymentMethods});

  BusinessPaymentState copyWith({
    PaymentMethodModel? selectedPaymentMethod,
    List<PaymentMethodModel>? paymentMethods,
  }) {
    return BusinessPaymentState(
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      paymentMethods: paymentMethods ?? this.paymentMethods,
    );
  }
}
