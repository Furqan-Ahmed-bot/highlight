import 'package:highlight/resources/basic_export.dart';

import '../provider/add_funds_provider.dart';

class BusinessAddFundView extends ConsumerWidget {
  const BusinessAddFundView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addfunds = ref.watch(addFundProvider);
    final addfund = ref.read(addFundProvider.notifier);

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
            controller: addfunds.amountController,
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
            onTap: () {
              addfund.addFunds(context);
            },
            text: addfunds.loading ? 'Processing' : AppStrings.continueStr,
            bgColor: context.primary,
          ),
        ],
      ),
    );
  }
}
