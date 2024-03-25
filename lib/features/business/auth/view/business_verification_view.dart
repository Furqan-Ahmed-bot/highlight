import 'package:highlight/features/business/auth/provider/business_auth_provider.dart';
import 'package:highlight/features/business/auth/provider/business_countdown_provider.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';

class BusinessVerificationView extends StatelessWidget {
  final String loginWith;
  BusinessVerificationView({
    super.key,
    this.loginWith = "",
  });

  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(context),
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
              color: colors.onSurface,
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
              disabledColor: colors.onInverseSurface.withOpacity(0.20),
              activeFillColor: colors.onSecondary,
              selectedFillColor: colors.onSecondary,
              selectedColor: colors.onInverseSurface.withOpacity(0.20),
              inactiveFillColor: colors.onSecondary,
              borderWidth: 1,
              fieldHeight: 52.h,
              fieldWidth: 52.w,
              inactiveColor: colors.onInverseSurface.withOpacity(0.20),
              activeColor: colors.onInverseSurface.withOpacity(0.20),
              inactiveBorderWidth: 1,
              activeBorderWidth: 1,
              disabledBorderWidth: 1,
              selectedBorderWidth: 1,
              activeBoxShadow: G.primaryShadow(context),
              inActiveBoxShadow: G.primaryShadow(context),
            ),
          ),
          0.032.sh.verticalSpace,
          Consumer(builder: (_, ref, c) {
            return CustomTextButton(
              onTap: () {
                if (ref.watch(businessAuthProvider).otpFor == OTPFor.forgot) {
                  Navigator.popAndPushNamed(
                    context,
                    RouteName.businessResetPassword,
                  );
                } else {
                  CustomDialog.freeSubscriptionConfirmation(
                    context,
                    onConfirm: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        RouteName.businessFreeSubscriptionPlanView,
                      );
                    },
                    onCancel: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        RouteName.businessCreateProfilePersonalInfo,
                      );
                    },
                  );
                }
              },
              text: AppStrings.continueStr,
              bgColor: colors.primary,
            );
          }),
          0.116.sh.verticalSpace,
          Consumer(
            builder: (_, ref, c) {
              final countController = ref.watch(businessCounterProvider);
              return CircularCountDownTimer(
                duration: 15,
                controller: countController,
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
                ringColor: colors.background,
                backgroundColor: Colors.transparent,
                strokeWidth: 15.0,

                strokeCap: StrokeCap.butt,
                textStyle: textStyle.labelLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: colors.primary,
                ),
                textFormat: CountdownTextFormat.MM_SS,
                isTimerTextShown: true,

                isReverse: true,
                //  isReverseAnimation: true,
                autoStart: true,
                onStart: () {
                  debugPrint('Countdown Started');
                },
                onComplete: () {
                  debugPrint('Countdown Ended');
                },
                onChange: (String timeStamp) {
                  // debugPrint('Countdown Changed $timeStamp');
                },
              );
            },
          ),
          0.06.sh.verticalSpace,
          Consumer(
            builder: (_, ref, c) => CustomText.authFooter(
                context,
                AppStrings.didNotRecieveCode,
                AppStrings.resend,
                () =>
                    ref.read(businessCounterProvider.notifier).restartTimer()),
          ),
          0.021.sh.verticalSpace,
        ],
      ),
    );
  }
}
