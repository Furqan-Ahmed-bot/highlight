import 'package:highlight/resources/basic_export.dart';
import '../../../../repository/addfunds/add_funds_repository.dart';
import '../state/add_funds_state.dart';

class AddFundProvider extends StateNotifier<AddFundState> {
  final AddFundsRepository repo;
  AddFundProvider({required this.repo})
      : super(AddFundState(amountController: TextEditingController()));

  Future<void> addFunds(
    BuildContext context,
  ) async {
    Utils.loader(context);

    var data = {'amount': state.amountController!.text};

    // await repo.addFundsToWallet(data).then((value) {
    //   G.Log(value);

    //   Utils.successBar(
    //     context: context,
    //     message: AppStrings.profileUpdatedSuccess,
    //   );
    // }).onError((error, stackTrace) {
    //   G.Log(error);
    //   Navigator.pop(context);
    //   Utils.errorSnack(
    //     context: context,
    //     message: error.toString(),
    //   );
    // });
  }
}

final StateNotifierProvider<AddFundProvider, AddFundState> addFundProvider =
    StateNotifierProvider<AddFundProvider, AddFundState>(
  (ref) => AddFundProvider(
    repo: AddFundsRepository(),
  ),
);
