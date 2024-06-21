import 'package:highlight/resources/app_config.dart';

class AppUrl {
  // API token
  static String tempApiToken(t) => 'Bearer $t';

  // Auth URL's
  static const String loginByEmail = '${AppConfig.baseUrl}users/auth/email';
  static const String register = '${AppConfig.baseUrl}users/auth/email';
 }
