import 'package:highlight/features/business/payment/provider/payment_method_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessSelectPaymentView extends ConsumerWidget {
  final PaymentFor paymentFor;
  const BusinessSelectPaymentView({
    super.key,
    required this.paymentFor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentMethods =
        ref.watch(businessPaymentMethodProvider).paymentMethods;
    final selectedMethod =
        ref.watch(businessPaymentMethodProvider).selectedPaymentMethod;
    final controller = ref.read(businessPaymentMethodProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.selectPaymentMethod,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          ...List.generate(
            paymentMethods.length,
            (i) => paymentMethodTile(
              context,
              paymentMethod: paymentMethods[i],
              isSelected: selectedMethod == paymentMethods[i],
              onTap: () => controller.selectMethod(
                paymentMethods[i],
              ),
            ),
          ),
          4.h.verticalSpace,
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
                  style: context.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: context.primary,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () {
            if (paymentFor == PaymentFor.subscription) {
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
            } else if (paymentFor == PaymentFor.fundForPostJob) {
              CustomDialog.jobSuccessfullyPosted(context);
            }
          },
          bgColor: context.primary,
          text: AppStrings.continueStr,
        ),
      ),
    );
  }

  Widget paymentMethodTile(
    BuildContext context, {
    required PaymentMethodModel paymentMethod,
    VoidCallback? onTap,
    bool isSelected = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: G.tileDecoration1(context),
        margin: EdgeInsets.only(
          bottom: 16.h,
        ),
        padding: EdgeInsets.symmetric(
          vertical: 20.h,
          horizontal: 20.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                paymentMethod.img.isNotEmpty
                    ? SvgPicture.asset(
                        paymentMethod.img,
                      )
                    : SvgPicture.asset(
                        AppAssets.svg.bankBlue,
                      ),
                16.w.horizontalSpace,
                Text(
                  paymentMethod.paymentTitle,
                  style: context.titleMedium,
                ),
              ],
            ),
            CustomRadionButton(value: isSelected),
          ],
        ),
      ),
    );
  }
}
