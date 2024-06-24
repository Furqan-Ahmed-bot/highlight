import 'package:highlight/resources/basic_export.dart';

class AuthState {
  final String email;
  final String? otp;
  final int currentTabIndex;
  final bool isRemeber;
  final OTPFor otpFor;
  final List<String> signTabs = [
    AppStrings.signIn,
    AppStrings.signUp,
  ];

  AuthState({
    this.email = '',
    this.otp,
    this.currentTabIndex = 0,
    this.isRemeber = true,
    this.otpFor = OTPFor.signUp,
  });

  AuthState copyWith({
    String? email,
    String? otp,
    int? currentTabIndex,
    bool? isRemeber,
    OTPFor? otpFor,
  }) {
    return AuthState(
      email: email ?? this.email,
      otp: otp ?? this.otp,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isRemeber: isRemeber ?? this.isRemeber,
      otpFor: otpFor ?? this.otpFor,
    );
  }
}
