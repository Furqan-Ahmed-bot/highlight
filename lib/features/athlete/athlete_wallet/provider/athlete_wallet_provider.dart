// ignore_for_file: prefer_const_constructors, avoid_print, use_key_in_widget_constructors, prefer_const_constructors_in_immutables, no_leading_underscores_for_local_identifiers, non_constant_identifier_names, unnecessary_brace_in_string_interps

import 'package:highlight/features/athlete/athlete_wallet/state/athlete_wallet_state.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../repository/addfunds/add_funds_repository.dart';

class AthleteWalletProvider extends StateNotifier<AthleteWalletState> {
  final AddFundsRepository repo;

  AthleteWalletProvider({
    required this.repo,
  }) : super(
          AthleteWalletState(
            athleteBanks: [
              BankModel(
                name: 'Chase Bank',
                accountNumber: '343958986467',
                image: AppAssets.images.bank2,
              ),
              BankModel(
                name: 'Wells Frago',
                accountNumber: '343958986467',
                image: AppAssets.images.bank1,
              ),
              BankModel(
                name: 'Bank of America',
                accountNumber: '343958986467',
                image: AppAssets.images.bank3,
              ),
            ],
          ),
        );

  void addBank({
    required String name,
    required String accountNumber,
  }) {
    if (name.isNotEmpty && accountNumber.isNotEmpty) {
      List<BankModel> _currentBanks = [...state.athleteBanks];
      _currentBanks.add(
        BankModel(
          name: name,
          image: getBankImage(name),
          accountNumber: accountNumber,
        ),
      );
      state = state.copyWith(
        athleteBanks: _currentBanks,
      );
    }
  }

  void removeBank({
    required BankModel bank,
  }) {
    List<BankModel> _currentBanks = [...state.athleteBanks];
    _currentBanks.remove(bank);
    state = state.copyWith(
      athleteBanks: _currentBanks,
    );
  }

  void setWithdrawBank(BankModel bank) {
    if (bank == state.withdrawBank) {
      state = AthleteWalletState(athleteBanks: state.athleteBanks);
    } else {
      state = state.copyWith(withdrawBank: bank);
    }
  }

  String getBankImage(String bankName) {
    switch (bankName) {
      case 'Wells Frago':
        return AppAssets.images.bank2;
      case 'Chase Bank':
        return AppAssets.images.bank1;
      case 'Bank of America':
        return AppAssets.images.bank3;
      default:
        return '';
    }
  }

  Future<dynamic> getfunds() async => await repo.getfunds().then((res) {
        G.Log(res);
        // Navigator.pop(context);
        final data = res["data"];
        //  G.widthdrawbalance = res["data"]['walletBalance'];
        G.Log(data);
        return data;
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });

  Future<dynamic> connectStripe(context) async {
    await repo.stripeConnect().then((res) {
      G.Log(res);

      final data = res["data"];
      final url = data['onboardingUrl'];
      print('Url is  ${url}');
      Navigator.pop(context);
      Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentWebView(url: url)));
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<void> AddBank(BuildContext context, data) async {
    state = state.copyWith(loading: true);
    // Utils.loader(context);

    // var dataa = {"accountNumber": "000999999991", "routingNumber": "110000000"};

    await repo.addBank(data).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(loading: false);
        var data = res['data'];

        List updatedBanks = List.from(state.allBanks)..add(data);

        state = state.copyWith(allBanks: updatedBanks);
        // state.allBanks.add(value)
        Navigator.pop(context);
      } else {
        state = state.copyWith(loading: false);
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> WithdrawAmount(
    BuildContext context,
  ) async {
    state = state.copyWith(loading: true);
    // Utils.loader(context);

    var data = {"bankAccountId": state.bankId, "withdrawAmount": int.parse(state.withdrawAmountController.text)};

    await repo.withdrawAmount(data).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(loading: false);
        // state.allBanks.add(value)
        Navigator.pop(context);
      } else {
        state = state.copyWith(loading: false);
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  getAllBanks() async {
    state = state.copyWith(loading: true);
    await repo.getAllBanks().then((res) {
      state = state.copyWith(loading: true);
      G.Log(res);

      final data = res["data"]['data'];

      state = state.copyWith(allBanks: data, loading: false);
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  setSelectedBank(bankname, bankid) {
    state = state.copyWith(bankName: bankname, bankId: bankid);

    if (bankid == state.selectedbankId) {
      state.copyWith(isSelected: true);
    }
    print('bank name ${bankid}');
  }
}

final StateNotifierProvider<AthleteWalletProvider, AthleteWalletState> athleteWalletPovider = StateNotifierProvider(
  (ref) => AthleteWalletProvider(repo: AddFundsRepository()),
);

AutoDisposeFutureProvider<dynamic> getAllBanksProvider =
    AutoDisposeFutureProvider<dynamic>((ref) => ref.read(athleteWalletPovider.notifier).getAllBanks());
AutoDisposeFutureProvider<dynamic> getAllBalance = AutoDisposeFutureProvider<dynamic>((ref) => ref.read(athleteWalletPovider.notifier).getfunds());

class PaymentWebView extends StatefulWidget {
  final String url;
  final title;

  const PaymentWebView({Key? key, required this.url, this.title = "Payment"}) : super(key: key);

  @override
  _PaymentWebViewState createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.contains('payment_success')) {
              // Handle success
            } else if (request.url.contains('payment_failure')) {
              // Handle failure
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text('${widget.title}'),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
