import 'package:highlight/resources/basic_export.dart';

extension PaddingExtensions on List<double> {
  EdgeInsetsGeometry symetricPad() =>
      EdgeInsets.symmetric(vertical: this[0], horizontal: this[1]);

  
  
}
