import 'package:highlight/resources/basic_export.dart';

class BusinessFreeSubscriptionPlanView extends StatelessWidget {
  const BusinessFreeSubscriptionPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.onPrimary,
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
        ),
        children: [
          182.h.verticalSpace,
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
              style: GoogleFonts.lato(
                fontSize: 21.sp,
                color: colors.primary,
                fontWeight: FontWeight.w400,
              ),
              children: [
                const TextSpan(
                  text:
                      'Highlight your business as a verified Premium Business user. Premium Businesses have specially marked profiles, can directly message athletes, and can make deals with every athlete on the platform with no school or geographical limits.',
                ),
                const TextSpan(
                  text: '\n\n Individual plan only. ',
                ),
                TextSpan(
                  text: '\$200/month ',
                  style: GoogleFonts.lato(
                    fontSize: 21.sp,
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const TextSpan(
                  text:
                      'automatically charged after 2 months free. Cancel anytime. Not available for users who have already tried\nPremium.',
                ),
              ],
            ),
          ),
          30.h.verticalSpace,
          CustomTextButton(
            text: AppStrings.continueStr,
            bgColor: colors.primary,
            onTap: () => Navigator.popAndPushNamed(
              context,
              RouteName.businessSelectPayment,
            ),
          ),
          30.h.verticalSpace,
          CustomTextButton(
            text: AppStrings.tryLater,
            bgColor: colors.onPrimary,
            bdColor: colors.primary,
            onTap: () => Navigator.popAndPushNamed(
              context,
              RouteName.businessCreateProfilePersonalInfo,
            ),
          ),
        ],
      ),
    );
  }
}
