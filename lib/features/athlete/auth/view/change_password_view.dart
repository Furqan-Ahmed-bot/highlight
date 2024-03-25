import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/features/athlete/auth/provider/auth_provider.dart';

class ChangePasswordView extends ConsumerWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(authProviderNotifier.notifier);
    return Scaffold(
      appBar: CustomAppBar.auth(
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
          CustomText.authHeading(AppStrings.enterYourNewPassword, context),
          80.h.verticalSpace,
          AuthTextField(
            label: AppStrings.newPassword,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
          ),
          16.h.verticalSpace,
          AuthTextField(
            label: AppStrings.confirmNewPassword,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
          ),
          40.h.verticalSpace,
          CustomTextButton(
            onTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            text: AppStrings.reset,
            shadowColor: const Color(0x59060606),
          ),
        ],
      ),
    );
  }
}
