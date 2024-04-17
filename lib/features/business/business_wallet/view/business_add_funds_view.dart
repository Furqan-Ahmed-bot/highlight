import 'package:highlight/resources/basic_export.dart';

class BusinessAddFundView extends StatelessWidget {
  const BusinessAddFundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.addFundsToMyWallet,
      ),
      body: ListView(
        padding: 24.0.horizontalPad(),
        children: [
          45.h.verticalSpace,
          Center(
            child: SvgPicture.asset(
              AppAssets.svg.addFund,
            ),
          ),
          50.h.verticalSpace,
          AuthTextField(
            hint: '\$0.00',
            textStyle: context.displayMedium,
            type: TextInputType.number,
            padding: EdgeInsets.symmetric(
              vertical: 13.h,
              horizontal: 20.w,
            ),
            label: AppStrings.enterAmount,
          ),
          30.h.verticalSpace,
          CustomTextButton(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.businessSelectPayment,
              arguments: const MyArguments(
                data: PaymentFor.fundForPostJob,
              ),
            ),
            text: AppStrings.continueStr,
            bgColor: context.primary,
          ),
        ],
      ),
    );
  }
}
