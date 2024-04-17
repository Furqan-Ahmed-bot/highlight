import 'package:highlight/features/business/auth/provider/business_auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessForgotPasswordView extends ConsumerWidget {
  const BusinessForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(businessAuthProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        onLeadingTap: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
        children: [
          0.035.sh.verticalSpace,
          G.logoImageBox(),
          80.h.verticalSpace,
          CustomText.authHeading(AppStrings.enterVerificationEmail, context),
          80.h.verticalSpace,
          AuthTextField(
            label: AppStrings.emaiID,
            hint: AppStrings.enterEmail,
            icon: AppAssets.svg.email,
          ),
          40.h.verticalSpace,
          CustomTextButton(
            onTap: () {
              authController.setOtpFor(OTPFor.forgot);
              Navigator.pushNamed(context, RouteName.businessVerification);
            },
            text: AppStrings.continueStr,
            shadowColor: const Color(0x59060606),
          ),
        ],
      ),
    );
  }
}
