import 'package:highlight/resources/basic_export.dart';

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
                  ]),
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

  static dynamic backWithoutSaveDialog(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: colors.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.yourChanges,
                    textAlign: TextAlign.center,
                    style: textStyles.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(AppStrings.backWithoutSavingSubTitle,
                      textAlign: TextAlign.center,
                      style: textStyles.titleMedium),
                  21.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(125.w, 44.h),
                          backgroundColor: colors.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: colors.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.save,
                          style: textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(125.w, 44.h),
                          padding: EdgeInsets.zero,
                          backgroundColor: colors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: colors.onPrimary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.dontSave,
                          style: textStyles.titleMedium?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
