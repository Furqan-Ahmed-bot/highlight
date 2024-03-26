import 'package:highlight/resources/basic_export.dart';

class Utils {
  static dynamic errorSnack(
      {required BuildContext context, required String message}) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(20),
      behavior: SnackBarBehavior.floating,
      backgroundColor: context.onPrimary,
      content: Text(
        message,
        style: context.bodySmall,
      ),
    ));
  }
}
