import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteSelectBankView extends ConsumerWidget {
  const AthleteSelectBankView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banks = ref.watch(athleteWalletPovider).athleteBanks;
    final selectedBank = ref.watch(athleteWalletPovider).withdrawBank;
    final walletController = ref.read(athleteWalletPovider.notifier);
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar.auth(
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
                    RouteName.athleteAddBank,
                  );
                },
                child: Text(
                  AppStrings.addNow,
                  style: textStyles.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.primary,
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
              RouteName.athleteWithdraw,
            );
          },
          bgColor: colors.primary,
          text: AppStrings.confirm,
        ),
      ),
    );
  }

  Widget bankDetailTile(
    BuildContext context, {
    required AthleteBankModel bank,
    VoidCallback? onTap,
    bool isSelected = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: G.tileDecoration1(colors),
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
                      style: textStyles.titleMedium,
                    ),
                    Text(
                      bank.accountNumber,
                      style: textStyles.titleSmall,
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
