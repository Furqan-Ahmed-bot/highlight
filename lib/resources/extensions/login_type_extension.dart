import 'package:highlight/resources/basic_export.dart';

extension LoginTypeExtensions on LoginType {
  // 'EMAIL', 'GOOGLE', 'FACEBOOK', 'APPLE'
  String toStringApiFormat() {
    switch (this) {
      case LoginType.email:
        return 'EMAIL';
      case LoginType.google:
        return 'GOOGLE';
      case LoginType.facebook:
        return 'FACEBOOK';
      case LoginType.apple:
        return 'APPLE';
      default:
        return '';
    }
  }
}
