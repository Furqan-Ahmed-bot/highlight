// ignore_for_file: unused_local_variable, unnecessary_null_comparison

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:highlight/features/auth/state/auth_state.dart';
import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/model/remeber_model.dart';
import 'package:highlight/repository/auth_repository.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/extensions/login_type_extension.dart';
import 'package:highlight/resources/extensions/user_type_extension.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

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

  Future<void> updateFcm() async {
    final data = {'fcmToken': G.fcmToken.toString()};
    await repo.updateFcm(data).then((res) async {
      if (res['status']['success'] == true) {
        G.Log('Fcm Updated Successfully');
      } else {
        G.Log('message ${res['message']}');
      }
    });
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
      saveUserToken(authToken);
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
      // "fcmToken" :G.fcmToken
    };

    G.Log(data);
    Utils.loader(context);
    await repo.login(data).then((res) async {
      authToken = res['data']['token'];
      G.Log(res);
      print(res);
      saveUserToken(authToken);
      await saveToken(res['data']).then((v) async {
        G.Log('login success');
        await repo.getProfile().then((userRes) {
          updateFcm();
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
              ref
                  .read(athleteCreateProfileProvider.notifier)
                  .addAtheleteData(userRes['data']);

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
    SharedPreferences spPref = await SharedPreferences.getInstance();
    String token = spPref.getString('authtoken').toString();
    getToken(token);
    try {
      if (token.isNotEmpty) {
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
              ref
                  .read(athleteCreateProfileProvider.notifier)
                  .addAtheleteData(userRes['data']);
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
        updateFcm();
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
          updateFcm();
          ref
              .read(athleteCreateProfileProvider.notifier)
              .addAtheleteData(userRes['data']);

          Navigator.pushNamedAndRemoveUntil(
              context, RouteName.athleteMainHome, (route) => false);
        }
      } else if (AppConfig.userType == UserType.business) {
        updateFcm();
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
          updateFcm();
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

  Future<void> getBusinessProfile({isProfileUpdated, context}) async {
    await repo.getProfile().then((res) {
      final data = res["data"];

      ref.read(businessProfileProvider.notifier).addUser(data);

      if (isProfileUpdated == true) {
        Navigator.pop(context);
        Navigator.pop(context);
        //          Navigator.pushNamedAndRemoveUntil(
        //   context,
        //   RouteName.businessMyProfle,
        //   (route) => false,
        // );
        Utils.successBar(
          context: context,
          message: 'Profile Updated Successfully',
        );
      }
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<GoogleSignInAccount?> signInWithGoogleUser(
      BuildContext context) async {
    try {
      Utils.loader(context);
      final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
      String? deviceToken = await _firebaseMessaging.getToken();
      String accessToken;
      String googleId;
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        G.Log('User cancelled the Google login');

        Utils.warningBar(context: context, message: 'Google Sign-In cancelled');
        return null;
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      accessToken = googleAuth.accessToken!;
      googleId = googleUser.id;
      G.Log("data of user");
      G.Log(googleUser);
      String displayName = "NewUser";
      String emailGoogle = "newuser@gmail.com";
      if (googleUser != null &&
          googleUser.displayName != null &&
          googleUser.email != null) {
        displayName = googleUser.displayName.toString();
        emailGoogle = googleUser.email.toString();
        // Split the displayName into first and last names
        List<String> nameParts = displayName.split(' ');
        String firstName = nameParts.isNotEmpty ? nameParts.first : '';
        String lastName =
            nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

        var data = {
          "role": AppConfig.userType.toStringApiFormat(),
          'loginMethod': "GOOGLE",
          'tokenSecret': googleAuth.idToken
        };

        await repo.login(data).then((res) async {
          G.Log(res);
          saveUserToken(authToken);
          await saveToken(res['data']).then((v) async {
            updateFcm();
            G.Log('login success');
            await repo.getProfile().then((userRes) {
              Navigator.pop(context);
              AppConfig.userType =
                  (userRes['data']['role'] as String).toUserType();
              if (AppConfig.userType == UserType.athlete) {
                if (!userRes['data']['isProfileComplete']) {
                  Navigator.popAndPushNamed(
                      context, RouteName.athleteCreateProfilePersonalInfo);
                } else if (!userRes['data']['hasUpdatedAthleteInfo']) {
                  Navigator.popAndPushNamed(
                      context, RouteName.athleteCreateProfileAcademicInfo);
                } else {
                  ref
                      .read(athleteCreateProfileProvider.notifier)
                      .addAtheleteData(userRes['data']);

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
        }).onError((error, stackTrace) {
          throw error is AppExceptions ? error : Exception(error);
        });
      }
    } catch (e) {
      Navigator.pop(context);
      Utils.successBar(
        context: context,
        message: e.toString(),
      );
      G.Log('Error occurred: $e');
    }
    return null;
  }

  // Future<void> signInWithAppleUser(
  //     BuildContext context, String socialType) async {
  //   try {
  //     showLoader(context);
  //     final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  //     String? deviceToken = await _firebaseMessaging.getToken();
  //     if (await SignInWithApple.isAvailable()) {
  //       final result = await SignInWithApple.getAppleIDCredential(
  //         scopes: [
  //           AppleIDAuthorizationScopes.email,
  //           AppleIDAuthorizationScopes.fullName,
  //         ],
  //       );
  //       // Default name if full name is not provided
  //       String firstname = "New";
  //       String lastname = "User";
  //       String emailApple = "newuser@gmail.com";
  //       // Check if result is not null and full name is available
  //       if (result != null &&
  //           result.givenName != null &&
  //           result.familyName != null &&
  //           result.email != null) {
  //         // fullName = '${result.givenName} ${result.familyName}';
  //         firstname = result.givenName.toString();
  //         lastname = result.familyName.toString();
  //         emailApple = result.email.toString();
  //       }
  //       print("first name: $firstname ");
  //       print(result);
  //       //final String? accessToken = result.identityToken;
  //       final String? email = result.email;
  //       final String? appleId = result.userIdentifier;
  //       final response =
  //           await NetworkHelper().postApi(ApiUrls().userSocialLogin, {
  //         "accessToken": appleId,
  //         "deviceToken": deviceToken,
  //         "deviceType": "Ios",
  //         "socialType": socialType,
  //         "userEmail": email,
  //       });
  //       hideLoader(context);
  //       logger.d(response.body);
  //       final body = response.body;
  //       final jsonBody = json.decode(body);
  //       if (response.statusCode == 200) {
  //         userToken = jsonBody['data']['userToken'];
  //         hideLoader(context);
  //         final bool isCompleteProfile =
  //             jsonBody['data']['profile']['isCreatedProfile'];
  //         if (isCompleteProfile) {
  //           // Navigate to user home page
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(builder: (context) => user_honepage()),
  //           );
  //         } else {
  //           // Navigate to create profile page
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(
  //                 builder: (context) => userCreateAppleProfile(
  //                       firstName: firstname,
  //                       lastName: lastname,
  //                       email: emailApple,
  //                     )),
  //           );
  //         }
  //       } else if (response.statusCode == 500) {
  //         showtoast(jsonBody['message']);
  //       } else {
  //         throw Exception(
  //             'Failed to make the API request. Status code: ${response.statusCode}');
  //       }
  //     } else {
  //       hideLoader(context);
  //       showtoast("Sign in with Apple cancelled");
  //     }
  //   } catch (e) {
  //     print('Error occurred: $e');
  //     print('Stack trace: $StackTrace');
  //     hideLoader(context);
  //     showtoast('An error occurred. Please try again.');
  //   }
  // }

  Future<void> changePassword(BuildContext context, data) async {
    G.Log(data);
    Utils.loader(context);
    await repo.changePassword(data).then((res) {
      G.Log(res);
      Navigator.pop(context);
      Navigator.pop(context);
      Utils.successBar(
        context: context,
        message: res['message'] ?? 'Password change successfully',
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
              ref: ref,
              repo: AuthRepository(),
            ));
