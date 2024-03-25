import 'dart:io';

import 'package:highlight/features/athlete/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class PreloginView extends StatelessWidget {
  const PreloginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.auth(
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
              RouteName.signIn,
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
              if (AppConfig.userType == UserType.athlete) {
                Navigator.pushNamedAndRemoveUntil(
                    context, RouteName.mainHome, (route) => false);
              }
              // Navigator.pushNamed(context, RouteName.createProfile);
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
              if (AppConfig.userType == UserType.athlete) {
                Navigator.pushNamedAndRemoveUntil(
                    context, RouteName.mainHome, (route) => false);
              }

              // Navigator.pushNamed(context, RouteName.createProfile);
            },
            text: AppStrings.loginWith(AppStrings.google),
            iconStr: AppAssets.svg.googleWhite,
            iconH: 15.h,
            iconW: 15.h,
            bgGradient: AppColor.redLinear,
            shadowColor: const Color(0x59CC3333),
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              if (AppConfig.userType == UserType.athlete) {
                Navigator.pushNamedAndRemoveUntil(
                    context, RouteName.mainHome, (route) => false);
              }

              // Navigator.pushNamed(context, RouteName.createProfile);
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
              ref.read(authProviderNotifier.notifier).setCurrentTab(1);
              Navigator.pushNamed(context, RouteName.signIn);
            });
          }),
        ],
      ),
    );
  }
}
