import 'package:highlight/model/remeber_model.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/features/auth/provider/auth_provider.dart';

class SignInView extends ConsumerStatefulWidget {
  const SignInView({super.key});

  @override
  ConsumerState<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends ConsumerState<SignInView> {
  final GlobalKey<FormState> _signInFormKey = GlobalKey<FormState>();

  final GlobalKey<FormState> _signUpFormKey = GlobalKey<FormState>();

  final TextEditingController signUpEmailController = TextEditingController();

  final TextEditingController signInEmailController = TextEditingController();

  final TextEditingController signUpPasswordController =
      TextEditingController();

  final TextEditingController signInPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => getRememberEmail());
  }

  getRememberEmail() async {
    await RememberMe().init();
    if (RememberMe.email != null) {
      signInEmailController.text = RememberMe.email ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = ref.watch(authStateProvider);
    final authController = ref.read(authStateProvider.notifier);
    final currentTab = authProvider.signTabs[authProvider.currentTabIndex];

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
          if (currentTab == AppStrings.signIn) signInTab(context, ref),
          if (currentTab == AppStrings.signUp) signUpTab(context, ref),
        ],
      ),
    );
  }

  Widget signInTab(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(authStateProvider);
    final authController = ref.read(authStateProvider.notifier);

    return Form(
      key: _signInFormKey,
      child: Column(
        children: [
          AuthTextField(
            maxLine: 1,
            label: AppStrings.emaiID,
            hint: AppStrings.enterEmail,
            icon: AppAssets.svg.email,
            controller: signInEmailController,
            validation: (v) {
              if (v == null || v.isEmpty) {
                return AppStrings.pleaseEnterEmail;
              } else if (!v.trim().isValidEmail()) {
                return AppStrings.enterValidEmailError;
              }

              return null;
            },
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            maxLine: 1,
            label: AppStrings.password,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
            controller: signInPasswordController,
            validation: (v) {
              if (v == null || v.isEmpty) {
                return AppStrings.pleaseEnter(AppStrings.password);
              } else if (!v.trim().isValidPassword()) {
                return AppStrings.passwordLengthError;
              }
              return null;
            },
          ),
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
                  RouteName.forgotPassword,
                ),
                child: Text(
                  AppStrings.forgotPassword,
                  style: context.bodySmall,
                ),
              ),
            ],
          ),
          0.043.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              G.Log(_signInFormKey.currentState?.validate());
              if (_signInFormKey.currentState?.validate() ?? false) {
                authController.login(
                  context,
                  type: LoginType.email,
                  email: signInEmailController.text.trim(),
                  password: signInPasswordController.text.trim(),
                );
              }
              // Navigator.pushNamedAndRemoveUntil(
              //     context, RouteName.athleteMainHome, (route) => false);
            },
            text: AppStrings.signIn,
            shadowColor: const Color(0x59060606),
          ),
          160.h.verticalSpace,
          CustomText.authFooter(
            context,
            AppStrings.dontHaveAnAccount,
            AppStrings.signUpHere,
            () => authController.setCurrentTab(1),
          ),
          0.032.sh.verticalSpace,
        ],
      ),
    );
  }

  Widget signUpTab(BuildContext context, WidgetRef ref) {
    final authController = ref.read(authStateProvider.notifier);

    return Form(
      key: _signUpFormKey,
      child: Column(
        children: [
          AuthTextField(
            maxLine: 1,
            label: AppStrings.emaiID,
            hint: AppStrings.enterEmail,
            icon: AppAssets.svg.email,
            controller: signUpEmailController,
            validation: (v) {
              if (v == null || v.isEmpty) {
                return AppStrings.pleaseEnterEmail;
              } else if (!v.trim().isValidEmail()) {
                return AppStrings.enterValidEmailError;
              }

              return null;
            },
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            maxLine: 1,
            label: AppStrings.password,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
            controller: signUpPasswordController,
            validation: (v) {
              if (v == null || v.isEmpty) {
                return AppStrings.pleaseEnter(AppStrings.password);
              } else if (!v.trim().isValidPassword()) {
                return AppStrings.passwordLengthError;
              }
              return null;
            },
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            maxLine: 1,
            label: AppStrings.confirmPassword,
            hint: AppStrings.enterPassword,
            icon: AppAssets.svg.lockGrey,
            validation: (v) {
              if (v == null || v.isEmpty) {
                return AppStrings.pleaseEnter(AppStrings.confirmPassword);
              } else if (!v.trim().isValidPassword()) {
                return AppStrings.confirmPasswordLengthError;
              } else if (signUpPasswordController.text.trim() != v.trim()) {
                return AppStrings.passwordMustBeSame;
              }
              return null;
            },
          ),
          0.043.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              G.Log(_signUpFormKey.currentState?.validate());
              if (_signUpFormKey.currentState?.validate() ?? false) {
                authController.register(
                  context,
                  email: signUpEmailController.text.trim(),
                  password: signUpPasswordController.text.trim(),
                );
              }
              // Navigator.pushNamed(context, RouteName.otpVerification);
              // Navigator.pushNamed(context, RouteName.createProfile);
            },
            text: AppStrings.signUp,
            shadowColor: const Color(0x59060606),
          ),
          98.h.verticalSpace,
          CustomText.authFooter(
            context,
            AppStrings.alreadyHaveAnAccount,
            AppStrings.signInHere,
            () => authController.setCurrentTab(0),
          ),
          0.032.sh.verticalSpace,
        ],
      ),
    );
  }
}
