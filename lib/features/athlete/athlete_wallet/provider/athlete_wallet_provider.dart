import 'package:highlight/features/athlete/athlete_wallet/state/athlete_wallet_state.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteWalletProvider extends StateNotifier<AthleteWalletState> {
  AthleteWalletProvider()
      : super(
          AthleteWalletState(
            athleteBanks: [
              AthleteBankModel(
                name: 'Chase Bank',
                accountNumber: '343958986467',
                image: AppAssets.images.bank2,
              ),
              AthleteBankModel(
                name: 'Wells Frago',
                accountNumber: '343958986467',
                image: AppAssets.images.bank1,
              ),
              AthleteBankModel(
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
      List<AthleteBankModel> _currentBanks = [...state.athleteBanks];
      _currentBanks.add(
        AthleteBankModel(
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
    required AthleteBankModel bank,
  }) {
    List<AthleteBankModel> _currentBanks = [...state.athleteBanks];
    _currentBanks.remove(bank);
    state = state.copyWith(
      athleteBanks: _currentBanks,
    );
  }

  void setWithdrawBank(AthleteBankModel bank) {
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
}

final StateNotifierProvider<AthleteWalletProvider, AthleteWalletState>
    athleteWalletPovider = StateNotifierProvider(
  (ref) => AthleteWalletProvider(),
);
