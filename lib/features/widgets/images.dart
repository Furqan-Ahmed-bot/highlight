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

  static Widget addImageBox(context, onTap) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 117.h,
        width: 117.w,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: colors.surface.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 20,
          )
        ], color: colors.onPrimary, borderRadius: BorderRadius.circular(7.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            radius: Radius.circular(7.r),
            color: colors.outline,
            dashPattern: const [7, 7],
            child: SizedBox(
              height: 117.h,
              width: 117.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_circle,
                    color: colors.outline,
                    size: 30,
                  ),
                  10.h.verticalSpace,
                  Text(
                    AppStrings.addMore,
                    style: textStyle.bodySmall?.copyWith(
                      color: colors.outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget imageBox(context, {File? image, VoidCallback? onDelete}) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return SizedBox(
      height: 127.h,
      width: 127.w,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: Container(
              height: 117.h,
              width: 117.w,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: colors.surface.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 20,
                  ),
                ],
                color: colors.primary,
                borderRadius: BorderRadius.circular(7.r),
                image: image != null
                    ? DecorationImage(
                        image: FileImage(image),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: SizedBox.square(
              dimension: 24.h,
              child: IconButton(
                onPressed: onDelete ?? () {},
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  iconSize: 15,
                  shape: OvalBorder(
                      side: BorderSide(color: colors.onSecondary, width: 2)),
                  backgroundColor: colors.error,
                  fixedSize: const Size.square(25),
                ),
                icon: Icon(
                  Icons.close,
                  color: colors.onSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
