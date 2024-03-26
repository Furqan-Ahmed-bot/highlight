import 'package:highlight/resources/basic_export.dart';

extension WidgetExtensions on Widget {
  Widget symetricPad(double vertical, double horizontal) => Padding(
        padding: EdgeInsets.symmetric(
          vertical: vertical,
          horizontal: horizontal,
        ),
        child: this,
      );
  Widget verticalPad(double vertical) => Padding(
        padding: EdgeInsets.symmetric(
          vertical: vertical,
        ),
        child: this,
      );
  Widget horizontalPad(double horizontal) => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
        ),
        child: this,
      );
}
