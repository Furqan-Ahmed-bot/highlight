// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:highlight/model/athlete_bank_model.dart';

class BusinessWalletState {
  final BankModel? withdrawBank;
  final List<BankModel> banks;

  BusinessWalletState({this.withdrawBank, required this.banks});

  BusinessWalletState copyWith({
    BankModel? withdrawBank,
    List<BankModel>? banks,
  }) {
    return BusinessWalletState(
      withdrawBank: withdrawBank ?? this.withdrawBank,
      banks: banks ?? this.banks,
    );
  }
}
