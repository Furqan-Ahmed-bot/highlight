import 'package:highlight/resources/basic_export.dart';

class AppColor {
  static ColorScheme lightScheme = const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0XFF172671),
      onPrimary: Color(0XFFFFFFFF),
      onPrimaryContainer: Color(0xff0D2333),
      onSurfaceVariant: Color(0XFF07DD40),
      secondary: Color(0XFFF6530F),
      onSecondary: Color(0XFFFFFFFF),
      error: Colors.red,
      onError: Color(0XFFFFFFFF),
      background: Color(0XFFFAFAFA),
      onBackground: Color(0XFFCCCCCC),
      surface: Color(0xff141414),
      onSurface: Color(0xFF2D2D2D),
      primaryContainer: Color(0xff1E1E1E),
      tertiary: Colors.black,
      outline: Color(0XFFB9B9B9)
      // primaryContainer: Color(0xFF333F51),
      ,
      inverseSurface: Color(0x4D0B105C),
      secondaryContainer: Color(0xffC2C2C2),
      onInverseSurface: Color(0XFF3A3A3C),
      shadow: Color(0xffA0A0A0),
      outlineVariant: Color(0XFF1C1C1C),
      inversePrimary: Color(0XFF10234E),
      surfaceVariant: Color(0XFF9C9C9C)
      );

  static const Color ratingBarBg = Color(0xffDDE2E8);
  static const Color rating1 = Color(0xffFE5858);
  static const Color rating2 = Color(0xff48576E);
  static const Color lightGreen = Color(0xff00AD07);
  static const Color rating4 = Color(0xff29B6F6);
  static const Color rating5 = Color(0xff007AB1);

  static LinearGradient bottomSheetBg = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0XFF5F697B),
        Color(0XFF242D3C),
      ]);

  static LinearGradient navBarBg = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0XFFFFFF8D),
        Color(0XFFFAB010),
      ]);

  static LinearGradient orangeLinear = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0XFFF98733),
        Color(0XFFFF6C00),
      ]);
  static LinearGradient blueLinear = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0XFF5C87FF),
        Color(0XFF2C56CF),
      ]);
  static LinearGradient redLinear = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0XFFFF4D4D),
        Color(0XFFFF0000),
      ]);

  static LinearGradient blackLinear = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0XFF363636),
        Color(0XFF000000),
      ]);
}
