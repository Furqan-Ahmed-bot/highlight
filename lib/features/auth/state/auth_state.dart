import 'package:highlight/resources/basic_export.dart';

class AuthState {
  final int currentTabIndex;
  final bool isRemeber;
  final OTPFor otpFor;
  final List<String> signTabs = [
    AppStrings.signIn,
    AppStrings.signUp,
  ];

  AuthState({
    this.currentTabIndex = 0,
    this.isRemeber = true,
    this.otpFor = OTPFor.signUp,
  });

  AuthState copyWith({
    int? currentTabIndex,
    bool? isRemeber,
    OTPFor? otpFor,
  }) {
    return AuthState(
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isRemeber: isRemeber ?? this.isRemeber,
      otpFor: otpFor ?? this.otpFor,
    );
  }
}
