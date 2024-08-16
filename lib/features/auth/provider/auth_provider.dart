import 'dart:developer';
import 'dart:io';

import 'package:highlight/features/auth/state/auth_state.dart';
import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/model/remeber_model.dart';
import 'package:highlight/repository/auth_repository.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/extensions/login_type_extension.dart';
import 'package:highlight/resources/extensions/user_type_extension.dart';

import '../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';

class AuthStateProvider extends StateNotifier<AuthState> {
  final StateNotifierProviderRef<AuthStateProvider, AuthState> ref;
  final AuthRepository repo;
  AuthStateProvider({
    required this.ref,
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

  Future<void> saveToken(data) async {
    try {
      await Future.wait([
        UserAuth(map: data).save(),
        UserAuth().init(),
      ]);
      return;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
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

  Future<void> forgotPassword(
    BuildContext context, {
    required String email,
  }) async {
    final data = {
      "email": email,
    };

    G.Log(data);
    Utils.loader(context);
    await repo.forgotPassword(data).then((res) {
      G.Log(res);
      setOtpFor(OTPFor.forgot);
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

  Future<void> resetPassword(
    BuildContext context, {
    String? newPassword,
  }) async {
    Utils.loader(context);
    final data = {
      "newPassword": newPassword,
    };
    G.Log(data);
    await repo.resetPassword(data).then((res) {
      G.Log(res);
      Navigator.pop(context);
      checkAndRouteUser(
        context,
        () => Utils.successBar(
          context: context,
          message: res['message'] ?? AppStrings.passwordResetSuccess,
        ),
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
    await repo.verifyOtp(data).then((res) async {
      G.Log(res);
      Navigator.pop(context);
      await saveToken(res['data']).then((value) {
        if (state.otpFor == OTPFor.forgot) {
          Navigator.popAndPushNamed(
            context,
            RouteName.resetPassword,
          );
          Utils.successBar(
            context: context,
            message: res['message'] ?? AppStrings.otpverifiedSuccess,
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
        throw Exception(error);
      });
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  Future<void> login(
    BuildContext context, {
    required LoginType type,
    required String email,
    required String password,
  }) async {
    final data = {
      "role": AppConfig.userType.toStringApiFormat(),
      "email": email,
      "password": password,
      "loginMethod": type.toStringApiFormat(),
    };

    G.Log(data);
    Utils.loader(context);
    await repo.login(data).then((res) async {
      G.Log(res);

      await saveToken(res['data']).then((v) async {
        G.Log('login success');
        await repo.getProfile().then((userRes) {
          Navigator.pop(context);
          AppConfig.userType = (userRes['data']['role'] as String).toUserType();
          if (AppConfig.userType == UserType.athlete) {
            if (!userRes['data']['isProfileComplete']) {
              Navigator.popAndPushNamed(
                  context, RouteName.athleteCreateProfilePersonalInfo);
            } else if (!userRes['data']['hasUpdatedAthleteInfo']) {
              Navigator.popAndPushNamed(
                  context, RouteName.athleteCreateProfileAcademicInfo);
            } else {
                            ref.read(athleteCreateProfileProvider.notifier).addAtheleteData(userRes['data']);

              Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.athleteMainHome, (route) => false);
            }
          } else if (AppConfig.userType == UserType.business) {
            if (!userRes['data']['isProfileComplete']) {
              Navigator.popAndPushNamed(
                  context, RouteName.businessCreateProfilePersonalInfo);
            } else if (!userRes['data']['hasUpdatedBusinessInfo']) {
              Navigator.popAndPushNamed(
                  context, RouteName.businessCreateProfileBusinessInfo);
            } else {
              ref
                  .read(businessProfileProvider.notifier)
                  .addUser(userRes['data']);
              Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.businessMainHome, (route) => false);
            }
          } else {
            throw Exception();
          }
          Utils.successBar(
            context: context,
            message: res['message'] ?? AppStrings.loginSuccess,
          );
        }).onError((error, stackTrace) {
          throw Exception(error);
        });
      }).onError((error, stackTrace) {
        throw Exception(error);
      });

      if (state.isRemeber) {
        await RememberMe(map: {'email': email}).save();
      } else {
        await RememberMe().clear();
      }
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  Future<void> autoLogin(BuildContext context) async {
    if (Platform.isIOS) {
      await LocalStorage.deletePreviousStorage();
    }
    await UserAuth().init();
    try {
      if (UserAuth.token.isNotEmpty) {
        await repo.getProfile().then((userRes) {
          G.Log(userRes);
          AppConfig.userType = (userRes['data']['role'] as String).toUserType();

          if (AppConfig.userType == UserType.athlete) {
            if (!userRes['data']['isProfileComplete']) {
              Navigator.popAndPushNamed(
                  context, RouteName.athleteCreateProfilePersonalInfo);
            } else if (!userRes['data']['hasUpdatedAthleteInfo']) {
              Navigator.popAndPushNamed(
                  context, RouteName.athleteCreateProfileAcademicInfo);
            } else {
              ref.read(athleteCreateProfileProvider.notifier).addAtheleteData(userRes['data']);
              Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.athleteMainHome, (route) => false);
            }
          } else if (AppConfig.userType == UserType.business) {
            if (!userRes['data']['isProfileComplete']) {
              Navigator.popAndPushNamed(
                  context, RouteName.businessCreateProfilePersonalInfo);
            } else if (!userRes['data']['hasUpdatedBusinessInfo']) {
              Navigator.popAndPushNamed(
                  context, RouteName.businessCreateProfileBusinessInfo);
            } else {
              ref
                  .read(businessProfileProvider.notifier)
                  .addUser(userRes['data']);
              Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.businessMainHome, (route) => false);
            }
          } else {
            throw Exception();
          }
        }).onError((error, stackTrace) {
          throw Exception(error);
        });
      } else {
        throw Exception();
      }
    } on Exception catch (e) {
      G.Log(e);
      await UserAuth().clear();
      await Future.delayed(const Duration(seconds: 1));
      Navigator.popAndPushNamed(context, RouteName.selectUser);
    }
  }

  Future<void> checkAndRouteUser(
    BuildContext context, [
    VoidCallback? onSuccess,
  ]) async {
    Utils.loader(context);
    await repo.getProfile().then((userRes) {
      Navigator.pop(context);
      AppConfig.userType = (userRes['data']['role'] as String).toUserType();
      if (AppConfig.userType == UserType.athlete) {
        if (!userRes['data']['isProfileComplete']) {
          Navigator.popAndPushNamed(
              context, RouteName.athleteCreateProfilePersonalInfo);
          Utils.errorSnack(
              context: context,
              message: "Please complete your profile to continue");
        } else if (!userRes['data']['hasUpdatedAthleteInfo']) {
          Navigator.popAndPushNamed(
              context, RouteName.athleteCreateProfileAcademicInfo);

          Utils.errorSnack(
              context: context,
              message: "Please complete your profile to continue");
        } else {
            ref.read(athleteCreateProfileProvider.notifier).addAtheleteData(userRes['data']);
           
          Navigator.pushNamedAndRemoveUntil(
              context, RouteName.athleteMainHome, (route) => false);
        }
      } else if (AppConfig.userType == UserType.business) {
        if (!userRes['data']['isProfileComplete']) {
          Navigator.popAndPushNamed(
              context, RouteName.businessCreateProfilePersonalInfo);

          Utils.errorSnack(
              context: context,
              message: "Please complete your profile to continue");
        } else if (!userRes['data']['hasUpdatedBusinessInfo']) {
          Navigator.popAndPushNamed(
              context, RouteName.businessCreateProfileBusinessInfo);

          Utils.errorSnack(
              context: context,
              message: "Please complete your profile to continue");
        } else {
          ref.read(businessProfileProvider.notifier).addUser(userRes['data']);
          Navigator.pushNamedAndRemoveUntil(
              context, RouteName.businessMainHome, (route) => false);
        }
      } else {
        throw Exception();
      }

      onSuccess?.call();
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }
  
  Future<void> getUserProfile() async{
     await repo.getProfile().then((res) {
        final data = res["data"];

        
          ref.read(businessProfileProvider.notifier).addUser(data);
        G.Log(data);
        return data;
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });
  } 

}

final StateNotifierProvider<AuthStateProvider, AuthState> authStateProvider =
    StateNotifierProvider<AuthStateProvider, AuthState>(
        (ref) => AuthStateProvider(
              ref: ref,
              repo: AuthRepository(),
            ));
