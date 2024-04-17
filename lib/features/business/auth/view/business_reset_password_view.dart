import 'package:highlight/resources/basic_export.dart';

class BusinessResetPasswordView extends ConsumerWidget {
  const BusinessResetPasswordView({super.key});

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
