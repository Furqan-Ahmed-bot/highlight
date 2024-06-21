import 'package:highlight/resources/basic_export.dart';

extension UserTypeExtensions on UserType {
  String toStringApiFormat() {
    switch (this) {
      case UserType.athlete:
        return 'ATHLETE';
      case UserType.business:
        return 'BUSINESS';
      default:
        return '';
    }
  }
}
