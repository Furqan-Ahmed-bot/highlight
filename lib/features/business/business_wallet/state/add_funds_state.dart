import 'package:highlight/resources/basic_export.dart';

class AddFundState {
  TextEditingController amountController;
  bool loading;

  AddFundState({
    required this.amountController,
    this.loading = false,
  });

  AddFundState copyWith({
    TextEditingController? amountController,
    bool? loading,
  }) {
    return AddFundState(
      amountController: amountController ?? this.amountController,
      loading: loading ?? this.loading,
    );
  }
}
