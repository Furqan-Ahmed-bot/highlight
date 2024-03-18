import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/utils/app_enum.dart';
import 'package:flutter/material.dart';

class CustomDialog {
    static dynamic successDialog(
    context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return showDialog(
      context: context,
      builder: (context) => Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 382.w,
                padding: EdgeInsets.symmetric(vertical: 30.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: colors.onPrimary,
                  boxShadow: [
                    BoxShadow(
                      color: colors.onPrimary.withOpacity(0.2),
                      blurRadius: 25,
                    )
                  ]
                ),
              
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppAssets.svg.success,
                      height: 104.h,
                      width: 104.w,
                    ),
                    24.h.verticalSpace,
                    Text(
                      AppStrings.thankYou,
                      style: textStyles.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    12.h.verticalSpace,
                    Text(
                      subTitle,
                      style: textStyles.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    24.h.verticalSpace,
                    CustomTextButton(
                      onTap: onTap,
                      text: buttonText,
                      bgColor: colors.primary,
                      fixedSize: Size(181.w, 44.h),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  static dynamic logoutDialog(
    context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return showDialog(
      context: context,
      barrierColor: colors.primary.withOpacity(0.9),
      builder: (context) => Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppStrings.logout1,
              style: textStyles.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.onTertiaryContainer,
              ),
            ),
            12.h.verticalSpace,
            Text(
              AppStrings.logoutSub,
              style: textStyles.titleMedium?.copyWith(
                color: colors.onTertiaryContainer,
              ),
            ),
            40.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextButton(
                  onTap: () => Navigator.pop(context),
                  text: AppStrings.cancel,
                  bgColor: colors.primary,
                  bdColor: colors.onPrimary,
                  bdWidth: 1.5,
                  fixedSize: Size(190.w, 55.h),
                ),
                10.w.horizontalSpace,
                CustomTextButton(
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                      context, RouteName.selectUser, (route) => false),
                  text: AppStrings.logout,
                  bgColor: colors.secondary,
                  fixedSize: Size(190.w, 55.h),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
