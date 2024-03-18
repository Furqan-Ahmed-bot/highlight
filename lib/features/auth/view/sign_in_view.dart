import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/widgets/tab_bar.dart';

class SignInView extends ConsumerWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textStyles = Theme.of(context).textTheme;
    final authProvider = ref.watch(authProviderNotifier);
    final authController = ref.read(authProviderNotifier.notifier);
    final currentTab = authProvider.signTabs[authProvider.currentTabIndex];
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
                    customSwitch(
                      context,
                      value: authProvider.isRemeber,
                      onTap: () => authController.toggleIsRemeber(),
                    ),
                    10.w.horizontalSpace,
                    Text(
                      AppStrings.rememberMe,
                      style: textStyles.bodySmall,
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteName.forgotPassword,
                  ),
                  child: Text(
                    AppStrings.forgotPassword,
                    style: textStyles.bodySmall,
                  ),
                ),
              ],
            ),
          ],
          0.043.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              if (currentTab ==
                  AppStrings.signIn) {
                Navigator.pushNamedAndRemoveUntil(
                    context, RouteName.mainHome, (route) => false);
              } else {
                authController.setOtpFor(OTPFor.signUp);
                Navigator.pushNamed(context, RouteName.verification);
              }
              // Navigator.pushNamed(context, RouteName.createProfile);
            },
            text: currentTab,
            shadowColor: const Color(0x59060606),
          ),
          if (currentTab == AppStrings.signIn) ...[
            160.h.verticalSpace,
            CustomText.authFooter(
                context,
                AppStrings.dontHaveAnAccount,
                AppStrings.signUpHere,
                () => authController.setCurrentTab(1))
          ] else ...[
            98.h.verticalSpace,
            CustomText.authFooter(
                context,
                AppStrings.alreadyHaveAnAccount,
                AppStrings.signInHere,
                () => authController.setCurrentTab(0))
          ]
        ],
      ),
    );
  }

  Widget customSwitch(context, {required bool value, VoidCallback? onTap}) {
    final colors = Theme.of(context).colorScheme;

    return Consumer(
      builder: (_, ref, c) {
        return InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            height: 17.h,
            width: 32.w,
            padding: const EdgeInsets.all(2.1),
            decoration: BoxDecoration(
                color: value ? colors.onSurfaceVariant : colors.outline,
                borderRadius: BorderRadius.circular(20.r)),
            child: Row(
              mainAxisAlignment:
                  value ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 6,
                  backgroundColor:
                      value ? colors.onSecondary : colors.background,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
