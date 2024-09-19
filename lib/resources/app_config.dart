import 'package:highlight/resources/app_enum.dart';

class AppConfig {
  // assets path
  static const String assetImagePath = "assets/images/";
  static const String assetSvgPath = "assets/svg/";
  static UserType userType = UserType.athlete;

  // API Version
  static const String apiVersion = 'v1';
  // API Url
  static const String baseUrl =
      // 'https://gqtpw5tc-4400.inc1.devtunnels.ms/api/$apiVersion/';
// 'https://xrwtph4c-4400.inc1.devtunnels.ms/api/$apiVersion/';
      'http://3.145.145.150:4400/api/$apiVersion/';

  static const String socketUrl =
      // 'https://xrwtph4c-4400.inc1.devtunnels.ms';
      'http://3.145.145.150:4400';
  //  'https://gqtpw5tc-4400.inc1.devtunnels.ms';
}
// http://3.145.145.150:4400/api/$apiVersion/'