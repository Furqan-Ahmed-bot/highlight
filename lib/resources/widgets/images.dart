import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class CustomImages {
  static Widget logo({double? h, w}) => SizedBox(
        width: w ?? 0.651.sw,
        height: h ?? 0.286.sh,
        child: Image.asset(
          AppAssets.images.logo,
          fit: BoxFit.cover,
        ),
      );

  static Widget userAvatar(
    BuildContext context, {
    File? file,
    double? height,
    double? width,
    double? borderLinearWidth,
    double? borderWhiteWidth,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      height: height ?? 50.h,
      width: width ?? 50.w,
      padding: EdgeInsets.all(borderLinearWidth ?? 2.5),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xff172671),
            Color(0xffF6530F),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: colors.onPrimary, width: borderWhiteWidth ?? 1)),
        child: ClipOval(
          child: file != null
              ? Image.file(
                  file,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  AppAssets.images.user1,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}
