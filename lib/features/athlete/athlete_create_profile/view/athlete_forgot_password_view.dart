import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';

class AthleteForgotPasswordView extends ConsumerWidget {
  const AthleteForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(athleteCreateProfileProvider.notifier);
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
              Navigator.pushNamed(context, RouteName.athleteVerification);
            },
            text: AppStrings.continueStr,
            shadowColor: const Color(0x59060606),
          ),
        ],
      ),
    );
  }
}
