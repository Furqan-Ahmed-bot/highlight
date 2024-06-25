import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';

class OtpVerificationView extends ConsumerWidget {
  OtpVerificationView({super.key});

  final TextEditingController otpController = TextEditingController();
  ValueNotifier<bool> showResend = ValueNotifier(false);
  final CountDownController countDownController = CountDownController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textStyle = Theme.of(context).textTheme;
    final authProvider = ref.watch(authStateProvider);
    final authController = ref.read(authStateProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(context),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
        children: [
          0.035.sh.verticalSpace,
          G.logoImageBox(),
          80.h.verticalSpace,
          CustomText.authHeading(AppStrings.enterYourOtp, context),
          Text(
            AppStrings.verficationSubEmail,
            style: textStyle.bodySmall?.copyWith(
              color: context.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          0.047.sh.verticalSpace,
          PinCodeTextField(
            appContext: context,
            length: 6,
            controller: otpController,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            enableActiveFill: true,
            textStyle: textStyle.labelLarge!.copyWith(
              color: const Color(0xff0D2333),
              fontWeight: FontWeight.w400,
            ),
            boxShadows: G.primaryShadow(context),
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(7.r),
              disabledColor: context.onInverseSurface.withOpacity(0.20),
              activeFillColor: context.onSecondary,
              selectedFillColor: context.onSecondary,
              selectedColor: context.onInverseSurface.withOpacity(0.20),
              inactiveFillColor: context.onSecondary,
              borderWidth: 1,
              fieldHeight: 52.h,
              fieldWidth: 52.w,
              inactiveColor: context.onInverseSurface.withOpacity(0.20),
              activeColor: context.onInverseSurface.withOpacity(0.20),
              inactiveBorderWidth: 1,
              activeBorderWidth: 1,
              disabledBorderWidth: 1,
              selectedBorderWidth: 1,
              activeBoxShadow: G.primaryShadow(context),
              inActiveBoxShadow: G.primaryShadow(context),
            ),
          ),
          0.010.sh.verticalSpace,
          if (authProvider.otp != null)
            Text(
              authProvider.otp.toString(),
              textAlign: TextAlign.center,
            ),
          0.010.sh.verticalSpace,
          CustomTextButton(
            onTap: () {
              // if (authProvider.otpFor == OTPFor.signUp) {
              if (otpController.text.trim().length < 6) {
                Utils.errorSnack(
                    context: context, message: "Please enter 6 digit OTP");
                return;
              }
              authController.verifyOtp(context, otp: otpController.text.trim());
              // } else {
              //   Navigator.pushNamed(context, RouteName.resetPassword);
              // }
            },
            text: AppStrings.continueStr,
            bgColor: context.primary,
          ),
          0.116.sh.verticalSpace,
          CircularCountDownTimer(
            duration: 30,
            controller: countDownController,
            width: 0.142.sh,
            height: 0.142.sh,
            fillColor: Colors.transparent,
            fillGradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0XFFFCFCFC),
                Color(0XFFF6530F),
                Color(0XFF172671),
                Color(0XFF172671),
              ],
            ),
            ringColor: context.background,
            backgroundColor: Colors.transparent,
            strokeWidth: 15.0,

            strokeCap: StrokeCap.butt,
            textStyle: textStyle.labelLarge?.copyWith(
              fontWeight: FontWeight.w400,
              color: context.primary,
            ),
            textFormat: CountdownTextFormat.MM_SS,
            isTimerTextShown: true,

            isReverse: true,
            //  isReverseAnimation: true,
            autoStart: true,
            onStart: () {
              debugPrint('Countdown Started');
              showResend.value = false;
            },
            onComplete: () {
              debugPrint('Countdown Ended');
              showResend.value = true;
            },
          ),
          0.06.sh.verticalSpace,
          ValueListenableBuilder(
              valueListenable: showResend,
              builder: (_, show, c) {
                if (showResend.value) {
                  return CustomText.authFooter(
                      context, AppStrings.didNotRecieveCode, AppStrings.resend,
                      () async {
                    await authController.resendOtp(context).then((value) {
                      if (value) {
                        countDownController.restart();
                      }
                    });
                  });
                } else {
                  return const SizedBox.shrink();
                }
              }),
          0.021.sh.verticalSpace,
        ],
      ),
    );
  }
}
