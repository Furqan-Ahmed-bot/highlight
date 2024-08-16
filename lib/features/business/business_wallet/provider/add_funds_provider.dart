import 'package:highlight/features/business/business_wallet/view/payment_intent.dart';
import 'package:highlight/resources/basic_export.dart';
import '../../../../repository/addfunds/add_funds_repository.dart';
import '../state/add_funds_state.dart';
import '../view/business_my_wallet_view.dart';

class AddFundProvider extends StateNotifier<AddFundState> {
  final AddFundsRepository repo;
  final StateNotifierProviderRef<AddFundProvider, AddFundState> ref;

  AddFundProvider({
    required this.repo,
    required this.ref,
  }) : super(AddFundState(amountController: TextEditingController()));

  void setLoading(bool _) {
    state = state.copyWith(loading: _);
  }

  void initSearchFilter() {
    state.amountController.text = '';
  }

  Future<void> addFunds(
    BuildContext context,
  ) async {
    setLoading(true);
    // Utils.loader(context);

    var data = {'amount': state.amountController.text};

    await repo.addFundsToWallet(data).then((res) async {
      G.Log(res);

      // final data = res["data"];
      String? clientSecret = res["data"]['clientSecret'];
      PaymentServices paymentServices = PaymentServices();
      await paymentServices
          .makePayment(clientSecret)
          .then((value) => clientSecret = null)
          .then((value) {
        Navigator.pop(context);

        ref.refresh(fundsFutureProvider);

        //  Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) => BusinessMyWalletView()));
      });

      setLoading(false);
      // Utils.successBar(
      //   context: context,
      //   message: AppStrings.profileUpdatedSuccess,
      // );
    }).onError((error, stackTrace) {
      G.Log(error);
      setLoading(false);
      Navigator.pop(context);

      Utils.errorSnack(
        context: context,
        message: 'The payment flow has been canceled',
      );
    });
  }

  Future<dynamic> getfunds() async => await repo.getfunds().then((res) {
        G.Log(res);
        // Navigator.pop(context);
        final data = res["data"];
         G.widthdrawbalance = res["data"]['walletBalance'];
        G.Log(data);
        return data;
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });
}

final StateNotifierProvider<AddFundProvider, AddFundState> addFundProvider =
    StateNotifierProvider<AddFundProvider, AddFundState>(
  (ref) => AddFundProvider(
    ref: ref,
    repo: AddFundsRepository(),
  ),
);

AutoDisposeFutureProvider<dynamic> fundsFutureProvider =
    AutoDisposeFutureProvider<dynamic>(
        (ref) => ref.read(addFundProvider.notifier).getfunds());
