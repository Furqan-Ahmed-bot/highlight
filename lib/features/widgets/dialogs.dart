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
                    style: textStyles.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (subTitle.isNotEmpty) ...[
                    12.h.verticalSpace,
                    Text(
                      subTitle,
                      style: textStyles.titleMedium,
                      textAlign: TextAlign.center,
                    )
                  ],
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
                    AppStrings.logout1,
                    textAlign: TextAlign.center,
                    style: textStyles.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(AppStrings.logoutSub,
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
                          AppStrings.cancel,
                          style: textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamedAndRemoveUntil(
                            context, RouteName.selectUser, (route) => false),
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
                          AppStrings.logout,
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

  static dynamic delete(
    context, {
    String? subTitle,
    String buttonText = '',
    VoidCallback? onDelete,
    double? buttonRadius,
  }) {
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
                    AppStrings.delete1,
                    textAlign: TextAlign.center,
                    style: textStyles.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(subTitle ?? AppStrings.deleteAccountSubTitle,
                      textAlign: TextAlign.center,
                      style: textStyles.titleMedium),
                  21.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: onDelete,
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
                          AppStrings.yesDelete,
                          style: textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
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
                          AppStrings.no,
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
                    style: textStyles.headlineLarge?.copyWith(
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
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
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

  static dynamic freeSubscriptionConfirmation(
    context, {
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    final colors = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Material(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 60.w,
                  vertical: 50.h,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: colors.onPrimary,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  children: [
                    Text(
                      AppStrings.freeTrialPremiumBusiness,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                          fontSize: 21.sp,
                          color: colors.primary,
                          fontWeight: FontWeight.w400),
                    ),
                    30.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryFreeTrial,
                      bgColor: colors.onPrimary,
                      bdColor: colors.primary,
                      fixedSize: Size(262.w, 44.h),
                      onTap: onConfirm,
                    ),
                    20.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryLater,
                      bgColor: colors.primary,
                      fixedSize: Size(262.w, 44.h),
                      onTap: onCancel,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
