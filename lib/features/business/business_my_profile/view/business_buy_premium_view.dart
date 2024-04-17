import 'package:highlight/resources/basic_export.dart';

class BusinessBuyPremiumView extends StatelessWidget {
  const BusinessBuyPremiumView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.onPrimary,
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
        ),
        children: [
          130.h.verticalSpace,
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
              style: GoogleFonts.lato(
                fontSize: 21.sp,
                color: context.primary,
                fontWeight: FontWeight.w400,
              ),
              children: [
                const TextSpan(
                  text:
                      'Premium Business users get to post\n jobs for every athlete on the platform, are marked as premium with a star on their account.\nIt may directly contact every athlete\non the platform and it will\n automatically charged',
                ),
                TextSpan(
                  text: ' \$200',
                  style: GoogleFonts.lato(
                    fontSize: 21.sp,
                    color: context.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const TextSpan(
                  text:
                      '/month after the free trial if you don’t  unsubscribe.',
                ),
              ],
            ),
          ),
          60.h.verticalSpace,
          CustomTextButton(
            text: AppStrings.continueStr,
            bgColor: context.primary,
            onTap: () => Navigator.popAndPushNamed(
              context,
              RouteName.businessSelectPayment,
              arguments: const MyArguments(
                data: PaymentFor.premiumTrial,
              ),
            ),
          ),
          30.h.verticalSpace,
          CustomTextButton(
            text: AppStrings.tryLater,
            bgColor: context.onPrimary,
            bdColor: context.primary,
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
