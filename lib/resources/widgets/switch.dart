import 'package:highlight/resources/basic_export.dart';

class CustomSwitch {
  static Widget green(context, {required bool value, VoidCallback? onTap}) {
    final colors = Theme.of(context).colorScheme;

    return Consumer(
      builder: (_, ref, c) {
        return InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            height: 17.h,
            width: 32.w,
            padding: const EdgeInsets.all(2.1),
            decoration: BoxDecoration(
                color: value ? colors.onSurfaceVariant : colors.outline,
                borderRadius: BorderRadius.circular(20.r)),
            child: Row(
              mainAxisAlignment:
                  value ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 6,
                  backgroundColor:
                      value ? colors.onSecondary : colors.background,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}