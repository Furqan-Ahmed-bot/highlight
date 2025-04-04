import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

import '../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../business/business_profile/provider/business_profile_provider.dart';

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
    return Consumer(builder: (context, WidgetRef ref, child) {
      final athlete = ref.watch(athleteCreateProfileProvider).atheletedata;
      final business = ref.watch(businessProfileProvider).user;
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
        child: SizedBox(
          height: 40,
          width: 40,
          child: ClipOval(
            child: Image.network(
              athlete != null ? athlete.profilePicture.toString() : business!.profilePicture.toString(),
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
    });
  }

  static Widget addImageBox(BuildContext context, onTap) {
    final textStyle = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 117.h,
        width: 117.w,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: context.surface.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 20,
          )
        ], color: context.onPrimary, borderRadius: BorderRadius.circular(7.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            radius: Radius.circular(7.r),
            color: context.outline,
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
                    color: context.outline,
                    size: 30,
                  ),
                  10.h.verticalSpace,
                  Text(
                    AppStrings.addMore,
                    style: textStyle.bodySmall?.copyWith(
                      color: context.outline,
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

  static Widget imageBox(BuildContext context, {File? image, VoidCallback? onDelete}) {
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
                    color: context.surface.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 20,
                  ),
                ],
                color: context.primary,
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
                  shape: OvalBorder(side: BorderSide(color: context.onSecondary, width: 2)),
                  backgroundColor: context.error,
                  fixedSize: const Size.square(25),
                ),
                icon: Icon(
                  Icons.close,
                  color: context.onSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget Dialogue(BuildContext context, {File? image, VoidCallback? onDelete}) {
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
                    color: context.surface.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 20,
                  ),
                ],
                color: context.primary,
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
                  shape: OvalBorder(side: BorderSide(color: context.onSecondary, width: 2)),
                  backgroundColor: context.error,
                  fixedSize: const Size.square(25),
                ),
                icon: Icon(
                  Icons.close,
                  color: context.onSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
