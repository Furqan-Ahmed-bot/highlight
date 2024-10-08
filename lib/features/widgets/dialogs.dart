import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomDialog {
  static dynamic successDialog(
    BuildContext context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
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
                  color: context.onPrimary,
                  boxShadow: [
                    BoxShadow(
                      color: context.onPrimary.withOpacity(0.2),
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
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (subTitle.isNotEmpty) ...[
                    12.h.verticalSpace,
                    Text(
                      subTitle,
                      style: context.titleMedium,
                      textAlign: TextAlign.center,
                    )
                  ],
                  24.h.verticalSpace,
                  CustomTextButton(
                    onTap: onTap,
                    text: buttonText,
                    bgColor: context.primary,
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

  static dynamic jobSuccessfullyPosted(BuildContext context) {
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
                  color: context.onPrimary,
                  boxShadow: [
                    BoxShadow(
                      color: context.onPrimary.withOpacity(0.2),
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
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(
                    'Your job has been posted successfully',
                    style: context.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  30.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomTextButton(
                        onTap: () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
                        bgColor: context.primary,
                        padding: EdgeInsets.zero,
                        widget: Text(
                          AppStrings.backToHome,
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.onPrimary,
                          ),
                        ),
                        fixedSize: Size(124.w, 44.h),
                      ),
                      30.w.horizontalSpace,
                      CustomTextButton(
                        onTap: () => Navigator.pushNamedAndRemoveUntil(
                          context,
                          RouteName.businessJobs,
                          (route) => route.isFirst,
                        ),
                        widget: Text(
                          AppStrings.jobs,
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        bdColor: context.primary,
                        bgColor: context.onPrimary,
                        padding: EdgeInsets.zero,
                        shadowColor: context.surface.withOpacity(0.1),
                        fixedSize: Size(124.w, 44.h),
                      ),
                    ],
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
    BuildContext context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: context.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.logout1,
                    textAlign: TextAlign.center,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(AppStrings.logoutSub,
                      textAlign: TextAlign.center, style: context.titleMedium),
                  21.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(125.w, 44.h),
                          backgroundColor: context.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.cancel,
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      Consumer(builder: (_, ref, c) {
                        return ElevatedButton(
                          onPressed: () async {
                            SharedPreferences preferences =
                                await SharedPreferences.getInstance();
                            await preferences.remove('authtoken');

                            Navigator.pushNamedAndRemoveUntil(context,
                                RouteName.selectUser, (route) => false);
                            await UserAuth().clear();

                            if (AppConfig.userType == UserType.business) {
                              ref
                                  .read(businessProfileProvider.notifier)
                                  .clearState();
                            } else {
                              ref
                                  .read(athleteCreateProfileProvider.notifier)
                                  .clearState();
                            }
                          },
                          // onPressed: () => Navigator.pushNamedAndRemoveUntil(
                          //     context, RouteName.selectUser, (route) => false),
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(125.w, 44.h),
                            padding: EdgeInsets.zero,
                            backgroundColor: context.primary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7.r),
                              side: BorderSide(
                                color: context.onPrimary.withOpacity(0.1),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Text(
                            AppStrings.logout,
                            style: context.titleMedium.copyWith(
                              color: context.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        );
                      }),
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
    BuildContext context, {
    String? subTitle,
    String buttonText = '',
    VoidCallback? onDelete,
    double? buttonRadius,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: context.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.delete1,
                    textAlign: TextAlign.center,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(subTitle ?? AppStrings.deleteAccountSubTitle,
                      textAlign: TextAlign.center, style: context.titleMedium),
                  21.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: onDelete,
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(125.w, 44.h),
                          backgroundColor: context.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.yesDelete,
                          style: context.titleMedium.copyWith(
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
                          backgroundColor: context.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.onPrimary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.no,
                          style: context.titleMedium.copyWith(
                            color: context.onPrimary,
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

  static dynamic backWithoutSaveDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: context.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.yourChanges,
                    textAlign: TextAlign.center,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(AppStrings.backWithoutSavingSubTitle,
                      textAlign: TextAlign.center, style: context.titleMedium),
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
                          backgroundColor: context.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.save,
                          style: context.titleMedium.copyWith(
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
                          backgroundColor: context.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.onPrimary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.dontSave,
                          style: context.titleMedium.copyWith(
                            color: context.onPrimary,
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

  static dynamic businessFundsAlert(
    BuildContext context, {
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: context.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 52.r,
                    backgroundColor: context.outline.withOpacity(0.5),
                    child: SvgPicture.asset(AppAssets.svg.alert),
                  ),
                  24.h.verticalSpace,
                  Text(
                    AppStrings.alert,
                    textAlign: TextAlign.center,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(
                    'Wallet Recharge Required: Please\nadd funds to your wallet',
                    textAlign: TextAlign.center,
                    style: context.titleMedium,
                  ),
                  30.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: onCancel,
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(141.w, 44.h),
                          backgroundColor: context.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.cancel,
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      ElevatedButton(
                        onPressed: onConfirm,
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(141.w, 44.h),
                          padding: EdgeInsets.zero,
                          backgroundColor: context.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.onPrimary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.addNow,
                          style: context.titleMedium.copyWith(
                            color: context.onPrimary,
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
    BuildContext context, {
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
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
                  color: context.onPrimary,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  children: [
                    Text(
                      AppStrings.freeTrialPremiumBusiness,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                          fontSize: 21.sp,
                          color: context.primary,
                          fontWeight: FontWeight.w400),
                    ),
                    30.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryFreeTrial,
                      bgColor: context.onPrimary,
                      bdColor: context.primary,
                      fixedSize: Size(262.w, 44.h),
                      onTap: onConfirm,
                    ),
                    20.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryLater,
                      bgColor: context.primary,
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

  static dynamic premiumSubscriptionAlert(
    BuildContext context, {
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: context.onPrimary,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 52.r,
                    backgroundColor: context.outline.withOpacity(0.5),
                    child: SvgPicture.asset(AppAssets.svg.alert),
                  ),
                  24.h.verticalSpace,
                  Text(
                    AppStrings.alert,
                    textAlign: TextAlign.center,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(
                    'You cannot use the feature unless You\nsubscribe as a premium business user.',
                    textAlign: TextAlign.center,
                    style: context.titleMedium,
                  ),
                  30.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: onCancel,
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(141.w, 44.h),
                          backgroundColor: context.onPrimary,
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.tryLater,
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.w.horizontalSpace,
                      ElevatedButton(
                        onPressed: onConfirm,
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(141.w, 44.h),
                          padding: EdgeInsets.zero,
                          backgroundColor: context.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                            side: BorderSide(
                              color: context.onPrimary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          AppStrings.subscribe,
                          style: context.titleMedium.copyWith(
                            color: context.onPrimary,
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

  static dynamic buyPremiumConfirmation(
    BuildContext context, {
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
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
                  color: context.onPrimary,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  children: [
                    Text(
                      '2 month free trial as a Premium Business',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                          fontSize: 21.sp,
                          color: context.primary,
                          fontWeight: FontWeight.w400),
                    ),
                    30.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryFreeTrial,
                      bgColor: context.onPrimary,
                      bdColor: context.primary,
                      fixedSize: Size(262.w, 44.h),
                      onTap: onConfirm,
                    ),
                    20.h.verticalSpace,
                    CustomTextButton(
                      text: AppStrings.tryLater,
                      bgColor: context.primary,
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
