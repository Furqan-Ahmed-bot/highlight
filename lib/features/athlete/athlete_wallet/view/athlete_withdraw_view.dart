import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteWithdrawView extends ConsumerWidget {
  const AthleteWithdrawView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bank = ref.watch(athleteWalletPovider).withdrawBank;
    final walletController = ref.read(athleteWalletPovider.notifier);
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.withdraw,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          buildWalletBalanceCard(context, balance: '\$15,658.2'),
          20.h.verticalSpace,
          if (bank != null)
            bankDetailTile(
              context,
              bank: bank,
            ),
          20.h.verticalSpace,
          AuthTextField(
            hint: '\$0.00',
            textStyle: textStyles.displayMedium,
            type: TextInputType.number,
            padding: EdgeInsets.symmetric(
              vertical: 13.h,
              horizontal: 20.w,
            ),
            label: AppStrings.enterTheAmountofTransfer,
          ),
          40.h.verticalSpace,
          CustomTextButton(
            bgColor: colors.primary,
            text: AppStrings.confirm,
            onTap: () {
              CustomDialog.successDialog(
                context,
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                buttonText: AppStrings.goBack,
                subTitle:
                    'You have successfully transferred\n\$325.00 in your account',
              );
            },
          )
        ],
      ),
    );
  }

  Widget buildWalletBalanceCard(context, {required String balance}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 25.h,
        horizontal: 20.w,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          7.r,
        ),
        color: colors.onPrimary,
        border: Border.all(
          color: colors.onInverseSurface.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.surface.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox.square(
            dimension: 42.h,
            child: Image.asset(
              AppAssets.images.purse,
            ),
          ),
          25.w.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.yourBalance,
                style: textStyles.bodySmall,
                // style: textStyles.,
              ),
              7.h.verticalSpace,
              Text(
                balance,
                style: textStyles.headlineMedium,
                // style: textStyles.,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget bankDetailTile(BuildContext context,
      {required AthleteBankModel bank, VoidCallback? onDelete}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      decoration: G.tileDecoration1(colors),
      margin: EdgeInsets.only(
        bottom: 16.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 11.h,
        horizontal: 20.w,
      ),
      child: Row(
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
    );
  }
}
