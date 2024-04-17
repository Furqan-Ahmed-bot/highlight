// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/athlete_bank_model.dart';

class AthleteWalletState {
  final BankModel? withdrawBank;
  final List<BankModel> athleteBanks;

  AthleteWalletState({this.withdrawBank, required this.athleteBanks});

  AthleteWalletState copyWith({
    BankModel? withdrawBank,
    List<BankModel>? athleteBanks,
  }) {
    return AthleteWalletState(
      withdrawBank: withdrawBank ?? this.withdrawBank,
      athleteBanks: athleteBanks ?? this.athleteBanks,
    );
  }
}
