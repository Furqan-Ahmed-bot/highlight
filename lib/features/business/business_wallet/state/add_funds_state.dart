import 'package:highlight/resources/basic_export.dart';

class AddFundState {
  TextEditingController amountController;

  AddFundState({
    required this.amountController,
  });

  AddFundState copyWith(TextEditingController? amountController) {
    return AddFundState(
      amountController: amountController ?? this.amountController,
    );
  }
}
