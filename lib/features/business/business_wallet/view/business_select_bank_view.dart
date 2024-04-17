import 'package:highlight/features/business/business_wallet/provider/business_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessSelectBankView extends ConsumerWidget {
  const BusinessSelectBankView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banks = ref.watch(businessWalletPovider).banks;
    final selectedBank = ref.watch(businessWalletPovider).withdrawBank;
    final walletController = ref.read(businessWalletPovider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.selectBank,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          ...List.generate(
            banks.length,
            (i) => bankDetailTile(
              context,
              bank: banks[i],
              isSelected: banks[i] == selectedBank,
              onTap: () => walletController.setWithdrawBank(banks[i]),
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
                    RouteName.businessAddBank,
                  );
                },
                child: Text(
                  AppStrings.addNow,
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
            Navigator.pushNamed(
              context,
              RouteName.businessWithdraw,
            );
          },
          bgColor: context.primary,
          text: AppStrings.confirm,
        ),
      ),
    );
  }

  Widget bankDetailTile(
    BuildContext context, {
    required BankModel bank,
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
          vertical: 11.h,
          horizontal: 20.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                bank.image.isNotEmpty
                    ? SizedBox(
                        height: 24,
                        width: 24,
                        child: Image.asset(
                          bank.image,
                          fit: BoxFit.cover,
                        ),
                      )
                    : SvgPicture.asset(
                        AppAssets.svg.bankBlue,
                      ),
                16.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bank.name,
                      style: context.titleMedium,
                    ),
                    Text(
                      bank.accountNumber,
                      style: context.titleSmall,
                    ),
                  ],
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
