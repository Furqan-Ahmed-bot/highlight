import 'dart:io';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessAuthState {
  final int currentTabIndex;
  final bool isRemeber;
    final DateTime? dob;
  File? profilePicture;
  final OTPFor otpFor;
  final List<String> signTabs = [
    AppStrings.signIn,
    AppStrings.signUp,
  ];

  BusinessAuthState({
    this.currentTabIndex = 0,
    this.isRemeber = true,
    this.profilePicture,
    this.otpFor = OTPFor.signUp,
    this.dob,
    });

  BusinessAuthState copyWith({
    int? currentTabIndex,
    bool? isRemeber,
    File? profilePicture,
    OTPFor? otpFor,
    DateTime? dob,
  }) {
    return BusinessAuthState(
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isRemeber: isRemeber ?? this.isRemeber,
      profilePicture: profilePicture ?? this.profilePicture,
      otpFor: otpFor ?? this.otpFor,
      dob: dob ?? this.dob,
     );
  }
}
