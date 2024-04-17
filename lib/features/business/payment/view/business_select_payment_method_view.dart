import 'package:highlight/features/business/payment/provider/payment_method_provider.dart';
import 'package:highlight/features/business/payment/view/payment_method_tile.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessSelectPaymentView extends ConsumerWidget {
  final PaymentFor? paymentFor;
  const BusinessSelectPaymentView({
    super.key,
    this.paymentFor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentMethods =
        ref.watch(businessPaymentMethodProvider).paymentMethods;
    // final selectedMethod =
    //     ref.watch(businessPaymentMethodProvider).selectedPaymentMethod;
    // final controller = ref.read(businessPaymentMethodProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: paymentFor == null
            ? AppStrings.paymentMethods
            : AppStrings.selectPaymentMethod,
      ),
      body: Column(
        children: [
          ListView.separated(
            padding: [30.0.h, 0.055.sw].symetricPad(),
            itemCount: paymentMethods.length,
            shrinkWrap: true,
            separatorBuilder: (_, i) => 16.h.verticalSpace,
            itemBuilder: (_, i) => PaymentMethodTile(
              i: i,
              isSildable: paymentFor == null,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppAssets.svg.addIconBlue,
              ),
              7.w.horizontalSpace,
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteName.businessAddCard,
                  );
                },
                child: Text(
                  AppStrings.addCard,
                  style: context.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: context.primary,
                  ),
                ),
              ),
              24.w.horizontalSpace,
            ],
          )
        ],
      ),
      bottomNavigationBar: paymentFor == null
          ? const SizedBox.shrink()
          : Padding(
              padding: EdgeInsets.only(
                left: 0.055.sw,
                right: 0.055.sw,
                bottom: 0.035.sh,
                top: 0.016.sh,
              ),
              child: CustomTextButton(
                onTap: () {
                  if (paymentFor != null &&
                      paymentFor == PaymentFor.subscription) {
                    CustomDialog.successDialog(
                      context,
                      buttonText: AppStrings.goBack,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                        Navigator.pushNamed(
                          context,
                          RouteName.businessCreateProfilePersonalInfo,
                        );
                      },
                    );
                  } else if (paymentFor != null &&
                      paymentFor == PaymentFor.fundForPostJob) {
                    CustomDialog.jobSuccessfullyPosted(context);
                  } else if (paymentFor != null &&
                      paymentFor == PaymentFor.premiumTrial) {
                    CustomDialog.successDialog(
                      context,
                      buttonText: AppStrings.goBack,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                    );
                  } else if (paymentFor != null &&
                      paymentFor == PaymentFor.subscriptionUpgrade) {
                    CustomDialog.successDialog(
                      context,
                      buttonText: AppStrings.goBack,
                      onTap: () => Navigator.popUntil(
                        context,
                        (route) => route.isFirst,
                      ),
                    );
                  }
                },
                bgColor: context.primary,
                text: AppStrings.continueStr,
              ),
            ),
    );
  }
}
