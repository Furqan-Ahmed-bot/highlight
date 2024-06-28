import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class ForgotPasswordView extends ConsumerWidget {
  ForgotPasswordView({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(authStateProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        onLeadingTap: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
      ),
      body: Form(
        key: formKey,
        child: ListView(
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
              controller: emailController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnterEmail;
                } else if (!v.trim().isValidEmail()) {
                  return AppStrings.enterValidEmailError;
                }

                return null;
              },
            ),
            40.h.verticalSpace,
            CustomTextButton(
              onTap: () {
                if (formKey.currentState?.validate() ?? false) {
                  authController.forgotPassword(
                    context,
                    email: emailController.text.trim(),
                  );
                }
                // Navigator.pushNamed(context, RouteName.otpVerification);
              },
              text: AppStrings.continueStr,
              shadowColor: const Color(0x59060606),
            ),
          ],
        ),
      ),
    );
  }
}
