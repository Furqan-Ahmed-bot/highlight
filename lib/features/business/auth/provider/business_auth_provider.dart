import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/features/business/auth/state/business_auth_state.dart';
import 'package:highlight/resources/app_enum.dart';

class BusinessAuthProvider extends StateNotifier<BusinessAuthState> {
  BusinessAuthProvider() : super(BusinessAuthState());

  void setDob(DateTime dob) {
    state = state.copyWith(dob: dob);
  }

  void setProfilePicture(File image) {
    state = state.copyWith(profilePicture: image);
  }

  void setCurrentTab(int currentTabIndex) {
    state = state.copyWith(currentTabIndex: currentTabIndex);
  }

  void toggleIsRemeber() {
    state = state.copyWith(isRemeber: !state.isRemeber);
  }

  void setOtpFor(OTPFor val) => state = state.copyWith(otpFor: val);
}

final AutoDisposeStateNotifierProvider<BusinessAuthProvider, BusinessAuthState>
    businessAuthProvider =
    AutoDisposeStateNotifierProvider<BusinessAuthProvider, BusinessAuthState>(
        (ref) => BusinessAuthProvider());
