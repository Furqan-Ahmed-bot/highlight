// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:highlight/model/athlete_bank_model.dart';

class AthleteWalletState {
  final BankModel? withdrawBank;
  final List<BankModel> athleteBanks;
  String bankName;
  String bankId;
  String selectedbankId;
  final List allBanks;
  final TextEditingController withdrawAmountController;
  bool loading;
  bool isSelected;

  AthleteWalletState({
    this.withdrawBank,
    required this.athleteBanks,
    this.allBanks = const [],
    this.bankName = '',
    this.bankId = '',
    this.selectedbankId = '',
    TextEditingController? withdrawAmountController,
    this.loading = false,
    this.isSelected = false,
  }) : withdrawAmountController = withdrawAmountController ?? TextEditingController();

  AthleteWalletState copyWith({
    BankModel? withdrawBank,
    List<BankModel>? athleteBanks,
    String? bankName,
    String? bankId,
    String? selectedbankId,
    List? allBanks,
    TextEditingController? withdrawAmountController,
    bool? loading,
    bool? isSelected
  }) {
    return AthleteWalletState(
      withdrawBank: withdrawBank ?? this.withdrawBank,
      athleteBanks: athleteBanks ?? this.athleteBanks,
      bankName: bankName ?? this.bankName,
      bankId: bankId ?? this.bankId,
      selectedbankId: selectedbankId ?? this.selectedbankId,
      allBanks: allBanks ?? this.allBanks,
      withdrawAmountController: withdrawAmountController ?? this.withdrawAmountController,
      loading: loading ?? this.loading,
      isSelected: isSelected ?? this.isSelected
    );
  }
}
