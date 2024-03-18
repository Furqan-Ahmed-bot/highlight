import 'package:highlight/resources/basic_export.dart';

class HomeFragment {
  final String title;
  final String icon;
  final String activeIcon;
  final String label;
  final Widget body;
  const HomeFragment({
    required this.title,
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.body,
  });
}
