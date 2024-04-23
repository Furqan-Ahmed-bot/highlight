import 'package:highlight/features/business/auth/provider/business_auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessPreloginView extends StatelessWidget {
  const BusinessPreloginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        onLeadingTap: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            Navigator.pushReplacementNamed(context, RouteName.selectUser);
          }
        },
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
        children: [
          0.035.sh.verticalSpace,
          G.logoImageBox(),
          107.h.verticalSpace,
          CustomTextButton(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.businessSignIn,
            ),
            text: AppStrings.loginWith(AppStrings.emailAddress),
            iconStr: AppAssets.svg.mailWhite,
            iconH: 13.h,
            iconW: 16.h,
            bgGradient: AppColor.orangeLinear,
            shadowColor: const Color(0x59F98733),
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              Navigator.pushNamed(
                  context, RouteName.businessCreateProfilePersonalInfo);
              // Navigator.pushNamedAndRemoveUntil(
              //     context, RouteName.businessMainHome, (route) => false);
            },
            text: AppStrings.loginWith(AppStrings.facebook),
            iconStr: AppAssets.svg.fbWhite,
            iconH: 15.h,
            iconW: 15.h,
            bgGradient: AppColor.blueLinear,
            shadowColor: const Color(0x594A67BA),
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              Navigator.pushNamed(
                  context, RouteName.businessCreateProfilePersonalInfo);
              // Navigator.pushNamedAndRemoveUntil(
              //     context, RouteName.businessMainHome, (route) => false);
            },
            text: AppStrings.loginWith(AppStrings.google),
            iconStr: AppAssets.svg.googleWhite,
            iconH: 15.h,
            iconW: 15.h,
            bgGradient: AppColor.redLinear,
            shadowColor: const Color.fromARGB(88, 179, 148, 148),
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              Navigator.pushNamed(
                  context, RouteName.businessCreateProfilePersonalInfo);
              // Navigator.pushNamedAndRemoveUntil(
              //     context, RouteName.businessMainHome, (route) => false);
            },
            text: AppStrings.loginWith(AppStrings.apple),
            iconStr: AppAssets.svg.appleWhite,
            iconH: 17.h,
            iconW: 14.h,
            bgGradient: AppColor.blackLinear,
            shadowColor: const Color(0x59060606),
          ),
          250.h.verticalSpace,
          Consumer(builder: (_, ref, v) {
            return CustomText.authFooter(
                context, AppStrings.dontHaveAnAccount, AppStrings.signUpHere,
                () {
              ref.read(businessAuthProvider.notifier).setCurrentTab(1);
              Navigator.pushNamed(context, RouteName.businessSignIn);
            });
          }),
        ],
      ),
    );
  }
}
