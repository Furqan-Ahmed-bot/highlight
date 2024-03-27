import 'package:highlight/resources/basic_export.dart';

extension doubleExtensions on double {
  EdgeInsetsGeometry verticalPad() => EdgeInsets.symmetric(vertical: this);
  EdgeInsetsGeometry horizontalPad() => EdgeInsets.symmetric(horizontal: this);

  EdgeInsetsGeometry allPad() => EdgeInsets.all(this);
  EdgeInsetsGeometry topPad() => EdgeInsets.only(top: this);
  EdgeInsetsGeometry bottomPad() => EdgeInsets.only(bottom: this);
  EdgeInsetsGeometry leftPad() => EdgeInsets.only(left: this);
  EdgeInsetsGeometry rightPad() => EdgeInsets.only(right: this);
}
