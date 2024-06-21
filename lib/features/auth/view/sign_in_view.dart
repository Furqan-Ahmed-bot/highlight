import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/features/auth/provider/auth_provider.dart';

class SignInView extends ConsumerWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(authStateProvider);
    final authController = ref.read(authStateProvider.notifier);
    final currentTab = authProvider.signTabs[authProvider.currentTabIndex];
    G.Log(authProvider.currentTabIndex);
    G.Log(currentTab);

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
          CustomTabBar.tabBar(
            context,
            options: authProvider.signTabs,
            currentIndex: authProvider.currentTabIndex,
            onChanged: (i) => authController.setCurrentTab(i),
          ),
          0.054.sh.verticalSpace,
          AuthTextField(
            label: AppStrings.emaiID,
            hint: AppStrings.enterEmail,
            icon: AppAssets.svg.email,
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            label: AppStrings.password,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
          ),
          if (currentTab == AppStrings.signUp) ...[
            0.017.sh.verticalSpace,
            AuthTextField(
              label: AppStrings.confirmPassword,
              hint: AppStrings.enterPassword,
              icon: AppAssets.svg.lockGrey,
            ),
          ],
          if (currentTab == AppStrings.signIn) ...[
            0.021.sh.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CustomSwitch.green(
                      context,
                      value: authProvider.isRemeber,
                      onTap: () => authController.toggleIsRemeber(),
                    ),
                    10.w.horizontalSpace,
                    Text(
                      AppStrings.rememberMe,
                      style: context.bodySmall,
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteName.athleteForgotPassword,
                  ),
                  child: Text(
                    AppStrings.forgotPassword,
                    style: context.bodySmall,
                  ),
                ),
              ],
            ),
          ],
          0.043.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              if (currentTab == AppStrings.signIn) {
                Navigator.pushNamedAndRemoveUntil(
                    context, RouteName.athleteMainHome, (route) => false);
              } else {
                authController.setOtpFor(OTPFor.signUp);
                Navigator.pushNamed(context, RouteName.athleteVerification);
              }
              // Navigator.pushNamed(context, RouteName.createProfile);
            },
            text: currentTab,
            shadowColor: const Color(0x59060606),
          ),
          if (currentTab == AppStrings.signIn) ...[
            160.h.verticalSpace,
            CustomText.authFooter(context, AppStrings.dontHaveAnAccount,
                AppStrings.signUpHere, () => authController.setCurrentTab(1))
          ] else ...[
            98.h.verticalSpace,
            CustomText.authFooter(context, AppStrings.alreadyHaveAnAccount,
                AppStrings.signInHere, () => authController.setCurrentTab(0))
          ]
        ],
      ),
    );
  }
}
