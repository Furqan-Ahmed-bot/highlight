// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/athlete_bank_model.dart';

class AthleteWalletState {
  final List<AthleteBankModel> athleteBanks;

  AthleteWalletState({required this.athleteBanks}); 

  AthleteWalletState copyWith({
    List<AthleteBankModel>? athleteBanks,
  }) {
    return AthleteWalletState(
      athleteBanks: athleteBanks ?? this.athleteBanks,
    );
  }
}
