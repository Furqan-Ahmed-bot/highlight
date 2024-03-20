// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/athlete_bank_model.dart';

class AthleteWalletState {
  final AthleteBankModel? withdrawBank;
  final List<AthleteBankModel> athleteBanks;

  AthleteWalletState({
    this.withdrawBank,
    required this.athleteBanks}); 

  AthleteWalletState copyWith({
    AthleteBankModel? withdrawBank,
    List<AthleteBankModel>? athleteBanks,
  }) {
    return AthleteWalletState(
      withdrawBank: withdrawBank ??  this.withdrawBank,
      athleteBanks: athleteBanks ?? this.athleteBanks,
    );
  }
}
