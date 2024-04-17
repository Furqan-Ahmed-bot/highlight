import 'package:highlight/resources/basic_export.dart';

class BusinessUpdatePasswordView extends ConsumerWidget {
  const BusinessUpdatePasswordView({super.key});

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
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          AuthTextField(
            label: AppStrings.existingPassword,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
          ),
          16.h.verticalSpace,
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
              // Navigator.popUntil(context, (route) => route.isFirst);
            },
            text: AppStrings.change,
            shadowColor: const Color(0x59060606),
          ),
        ],
      ),
    );
  }
}
