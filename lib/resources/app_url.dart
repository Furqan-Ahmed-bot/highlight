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

  //busines

  static const String businessJob = '${AppConfig.baseUrl}jobs';
  static const String geAllJobs = '${AppConfig.baseUrl}businesses/jobs';
  static const String geAllSports = '${AppConfig.baseUrl}sports';
  static const String geAllAthletes = '${AppConfig.baseUrl}athletes?take=3';
  static const String getNewAthletes =
      '${AppConfig.baseUrl}athletes?type=New&take=3';
  static const String getPopularAthletes =
      '${AppConfig.baseUrl}athletes?type=Popular&take=3';
  static const String getRegionalAthletes =
      '${AppConfig.baseUrl}athletes?type=Regional&take=3';

  // static const String geSingleAthlete = '${AppConfig.baseUrl}athletes/${27}}';
  static const String addFunds = '${AppConfig.baseUrl}users/wallet/deposit';
  static const String getFunds = '${AppConfig.baseUrl}users/wallet';
}
