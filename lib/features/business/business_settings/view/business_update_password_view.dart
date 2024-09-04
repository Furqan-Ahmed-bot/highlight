import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessUpdatePasswordView extends ConsumerWidget {
  BusinessUpdatePasswordView({super.key});

  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmnewPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
            vertical: 30.h,
          ),
          children: [
            AuthTextField(
              controller: oldPasswordController,
              label: AppStrings.existingPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
              validation: (val) {
                if (val == null || val.isEmpty) {
                  return AppStrings.pleaseEnter('Password');
                }
                return null;
              },
            ),
            16.h.verticalSpace,
            AuthTextField(
              controller: newPasswordController,
              label: AppStrings.newPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
              validation: (val) {
                if (val == null || val.isEmpty) {
                  return AppStrings.pleaseEnter('New Password');
                }
              },
            ),
            16.h.verticalSpace,
            AuthTextField(
              controller: confirmnewPasswordController,
              label: AppStrings.confirmNewPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
              validation: (val) {
                if (val == null || val.isEmpty) {
                  return AppStrings.pleaseEnter('Confirm Password');
                }

                if (newPasswordController.text !=
                    confirmnewPasswordController.text) {
                  return 'Password Does Not Match';
                }
              },
            ),
            40.h.verticalSpace,
            CustomTextButton(
              onTap: () {
                if (formKey.currentState?.validate() ?? false) {
                  var data = {
                    "oldPassword": oldPasswordController.text,
                    "newPassword": newPasswordController.text
                  };

                  ref
                      .read(authStateProvider.notifier)
                      .changePassword(context, data);
                }

                //
                // Navigator.popUntil(context, (route) => route.isFirst);
              },
              text: AppStrings.change,
              shadowColor: const Color(0x59060606),
            ),
          ],
        ),
      ),
    );
  }
}
