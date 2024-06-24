import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/features/auth/state/auth_state.dart';
import 'package:highlight/repository/auth_repository.dart';
import 'package:highlight/resources/app_enum.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/extensions/user_type_extension.dart';

class AuthStateProvider extends StateNotifier<AuthState> {
  final AuthRepository repo;
  AuthStateProvider({
    required this.repo,
  }) : super(AuthState());

  void setCurrentTab(int currentTabIndex) {
    state = state.copyWith(currentTabIndex: currentTabIndex);
  }

  void toggleIsRemeber() {
    state = state.copyWith(isRemeber: !state.isRemeber);
  }

  void setOtpFor(OTPFor val) {
    if (val != state.otpFor) {
      state = state.copyWith(otpFor: val);
    }
  }

  void setOtpAndEmail({String? email, String? otp}) {
    state = state.copyWith(email: email, otp: otp);
  }

  // Api Callings

  Future<void> register(
    BuildContext context, {
    required String email,
    required String password,
  }) async {
    final data = {
      "role": AppConfig.userType.toStringApiFormat(),
      "email": email,
      "password": password,
    };

    G.Log(data);
    Utils.loader(context);
    await repo.register(data).then((res) {
      G.Log(res);
      setOtpFor(OTPFor.signUp);
      setOtpAndEmail(
        email: email,
        otp: res['data']['otp'],
      );
      Navigator.pop(context);
      Navigator.popAndPushNamed(context, RouteName.otpVerification);
      Utils.successBar(
        context: context,
        message: res['message'] ?? AppStrings.otpSentSuccess,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  Future<bool> resendOtp(BuildContext context) async {
    bool resStatus = false;
    final data = {
      "email": state.email,
    };

    G.Log(data);
    Utils.loader(context);
    await repo.resendOtp(data).then((res) {
      G.Log(res);
      setOtpAndEmail(otp: res['data']['otp']);
      Navigator.pop(context);
      Utils.successBar(
        context: context,
        message: res['message'] ?? AppStrings.otpSentSuccess,
      );
      resStatus = true;
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
      resStatus = false;
    });

    return resStatus;
  }

  Future<void> verifyOtp(BuildContext context, {required String otp}) async {
    final data = {
      "email": state.email,
      "otp": otp,
    };

    G.Log(data);
    Utils.loader(context);
    await repo.verifyOtp(data).then((res) {
      G.Log(res);
      Navigator.pop(context);

      if (state.otpFor == OTPFor.forgot) {
        Navigator.popAndPushNamed(
          context,
          RouteName.resetPassword,
        );
      } else {
        state = AuthState();
        if (AppConfig.userType == UserType.athlete) {
          Navigator.popAndPushNamed(
            context,
            RouteName.athleteCreateProfilePersonalInfo,
          );
        } else {
          Navigator.popAndPushNamed(
            context,
            RouteName.businessCreateProfilePersonalInfo,
          );
        }
      }
      Utils.successBar(
        context: context,
        message: res['message'] ?? AppStrings.otpverifiedSuccess,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }
}

final StateNotifierProvider<AuthStateProvider, AuthState> authStateProvider =
    StateNotifierProvider<AuthStateProvider, AuthState>(
        (ref) => AuthStateProvider(
              repo: AuthRepository(),
            ));
