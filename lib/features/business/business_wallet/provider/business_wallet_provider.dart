import 'package:highlight/features/business/business_wallet/state/business_wallet_state.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessWalletProvider extends StateNotifier<BusinessWalletState> {
  BusinessWalletProvider()
      : super(
          BusinessWalletState(
            banks: [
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
      List<BankModel> _currentBanks = [...state.banks];
      _currentBanks.add(
        BankModel(
          name: name,
          image: getBankImage(name),
          accountNumber: accountNumber,
        ),
      );
      state = state.copyWith(
        banks: _currentBanks,
      );
    }
  }

  void removeBank({
    required BankModel bank,
  }) {
    List<BankModel> _currentBanks = [...state.banks];
    _currentBanks.remove(bank);
    state = state.copyWith(
      banks: _currentBanks,
    );
  }

  void setWithdrawBank(BankModel bank) {
    if (bank == state.withdrawBank) {
      state = BusinessWalletState(banks: state.banks);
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
}

final StateNotifierProvider<BusinessWalletProvider, BusinessWalletState>
    businessWalletPovider = StateNotifierProvider(
  (ref) => BusinessWalletProvider(),
);
