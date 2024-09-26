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
      // 'http://3.145.145.150:4400/api/$apiVersion/';
      // 'https://gqtpw5tc-4400.inc1.devtunnels.ms/api/$apiVersion/';
// 'https://xrwtph4c-4400.inc1.devtunnels.ms/api/$apiVersion/';
      'http://18.117.174.90:4400/api/$apiVersion/';

  static const String socketUrl = 'http://18.117.174.90:4400/';
      // 'http://3.145.145.150:4400';
     // 'https://xrwtph4c-4400.inc1.devtunnels.ms';
  //  'https://gqtpw5tc-4400.inc1.devtunnels.ms';
}
// http://3.145.145.150:4400/api/$apiVersion/'

