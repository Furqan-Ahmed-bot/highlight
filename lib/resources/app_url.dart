import 'package:highlight/resources/app_config.dart';

class AppUrl {
  // API token
  static String tempApiToken(t) => 'Bearer $t';

  // Auth URL's
  static const String register = '${AppConfig.baseUrl}users/auth/register';
  static const String forgotPassword =
      '${AppConfig.baseUrl}users/auth/forgot-password';
  static const String resetPassword =
      '${AppConfig.baseUrl}users/auth/reset-password';
  static const String resendOtp = '${AppConfig.baseUrl}users/auth/resend-otp';
  static const String verifyOtp = '${AppConfig.baseUrl}users/auth/verify-otp';
  static const String login = '${AppConfig.baseUrl}users/auth/login';

  //Profile
  static const String myProfile = '${AppConfig.baseUrl}users/me';
  static const String uploadProfilePicture =
      '${AppConfig.baseUrl}users/me/upload-profile-picture';
  static const String uploadAttachment =
      '${AppConfig.baseUrl}users/me/upload-attachment';
  static const String uploadAcademicsInfo =
      '${AppConfig.baseUrl}users/me/athlete-info';
  static const String uploadBusinessInfo =
      '${AppConfig.baseUrl}users/me/business-info';
}
