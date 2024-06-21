import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/features/auth/state/auth_state.dart';
import 'package:highlight/resources/app_enum.dart';

class AuthStateProvider extends StateNotifier<AuthState> {
  AuthStateProvider() : super(AuthState());

  void setCurrentTab(int currentTabIndex) {
    state = state.copyWith(currentTabIndex: currentTabIndex);
  }

  void toggleIsRemeber() {
    state = state.copyWith(isRemeber: !state.isRemeber);
  }

  void setOtpFor(OTPFor val) => state = state.copyWith(otpFor: val);
}

final StateNotifierProvider<AuthStateProvider, AuthState> authStateProvider =
    StateNotifierProvider<AuthStateProvider, AuthState>(
        (ref) => AuthStateProvider());
