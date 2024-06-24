import 'package:highlight/resources/app_config.dart';

class AppUrl {
  // API token
  static String tempApiToken(t) => 'Bearer $t';

  // Auth URL's
  static const String register = '${AppConfig.baseUrl}users/auth/register';
  static const String resendOtp = '${AppConfig.baseUrl}users/auth/resend-otp';
  static const String verifyOtp = '${AppConfig.baseUrl}users/auth/verify-otp';
}
