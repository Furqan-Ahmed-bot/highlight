import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class ResetPasswordView extends ConsumerWidget {
  ResetPasswordView({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        onLeadingTap: () async {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
            await UserAuth().clear();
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
            CustomText.authHeading(AppStrings.enterYourNewPassword, context),
            80.h.verticalSpace,
            AuthTextField(
              label: AppStrings.newPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
              controller: passwordController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(AppStrings.password);
                } else if (!v.trim().isValidPassword()) {
                  return AppStrings.passwordLengthError;
                }
                return null;
              },
            ),
            16.h.verticalSpace,
            AuthTextField(
              label: AppStrings.confirmNewPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(AppStrings.confirmPassword);
                } else if (!v.trim().isValidPassword()) {
                  return AppStrings.confirmPasswordLengthError;
                } else if (passwordController.text.trim() != v) {
                  return AppStrings.passwordMustBeSame;
                }
                return null;
              },
            ),
            40.h.verticalSpace,
            CustomTextButton(
              onTap: () {
                // Navigator.pop(context);
                // Navigator.pop(context);
                G.Log(UserAuth.token);
                ref.read(authStateProvider.notifier).resetPassword(
                      context,
                      newPassword: passwordController.text.trim(),
                    );
              },
              text: AppStrings.reset,
              shadowColor: const Color(0x59060606),
            ),
            20.h.verticalSpace,
            Text(
              'OR',
              style: context.bodySmall,
              textAlign: TextAlign.center,
            ),
            20.h.verticalSpace,
            InkWell(
              onTap: () => ref
                  .read(authStateProvider.notifier)
                  .checkAndRouteUser(context),
              child: Text(
                'Continue to the App',
                style: context.titleMedium.copyWith(
                  color: context.secondary,
                  decorationColor: context.secondary,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
