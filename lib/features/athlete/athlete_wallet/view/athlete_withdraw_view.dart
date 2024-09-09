// ignore_for_file: unused_local_variable

import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteWithdrawView extends ConsumerWidget {
  const AthleteWithdrawView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bank = ref.watch(athleteWalletPovider).withdrawBank;
    final walletController = ref.read(athleteWalletPovider.notifier);
    final walletProvider = ref.read(athleteWalletPovider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.withdraw,
    

      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          buildWalletBalanceCard(context, balance: '\$ ${G.widthdrawbalance}'),
          20.h.verticalSpace,
          if (walletProvider.bankName.isNotEmpty)
            bankDetailTile(
              context,
              bankname: walletProvider.bankName,
              accno: '1100'
            ),
          20.h.verticalSpace,
          AuthTextField(
            controller: walletProvider.withdrawAmountController,
            hint: '\$0.00',
            textStyle: context.displayMedium,
            type: TextInputType.number,
            padding: EdgeInsets.symmetric(
              vertical: 13.h,
              horizontal: 20.w,
            ),
            label: AppStrings.enterTheAmountofTransfer,
          ),
          40.h.verticalSpace,
          CustomTextButton(
            bgColor: context.primary,
            text: AppStrings.confirm,
            loader: walletProvider.loading? true : false,
            onTap: () {

              if(walletProvider.withdrawAmountController.text.isEmpty){
                             Utils.warningBar(context: context, message: "Please Enter Withdraw Amount");

              }
              else{
                walletController.WithdrawAmount(context);
                 
              }

              
              // CustomDialog.successDialog(
              //   context,
              //   onTap: () {
              //     Navigator.popUntil(context, (route) => route.isFirst);
              //   },
              //   buttonText: AppStrings.goBack,
              //   subTitle:
              //       'You have successfully transferred\n\$325.00 in your account',
              // );
            },
          )
        ],
      ),
    );
  }

  Widget buildWalletBalanceCard(BuildContext context,
      {required String balance}) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 25.h,
        horizontal: 20.w,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          7.r,
        ),
        color: context.onPrimary,
        border: Border.all(
          color: context.onInverseSurface.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: context.surface.withOpacity(0.1),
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
                style: context.bodySmall,
                // style:  context.,
              ),
              7.h.verticalSpace,
              Text(
                balance,
                style: context.headlineMedium,
                // style:  context.,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget bankDetailTile(BuildContext context,
      { VoidCallback? onDelete , final bankname , final accno}) {
    return Container(
      decoration: G.tileDecoration1(context),
      margin: EdgeInsets.only(
        bottom: 16.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 11.h,
        horizontal: 20.w,
      ),
      child: Row(
        children: [
       SvgPicture.asset(
                  AppAssets.svg.bankBlue,
                ),
          16.w.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bankname,
                style: context.titleMedium,
              ),
              Text(
              accno,
                style: context.titleSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
