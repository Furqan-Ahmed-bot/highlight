import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteBankDetailsView extends ConsumerWidget {
  const AthleteBankDetailsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banks = ref.watch(athleteWalletPovider).athleteBanks;
    final walletController = ref.read(athleteWalletPovider.notifier);

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.bankDetails,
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
              onDelete: () {
                walletController.removeBank(bank: banks[i]);
                Navigator.pop(context);
              },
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
    );
  }

  Widget bankDetailTile(BuildContext context,
      {required AthleteBankModel bank, VoidCallback? onDelete}) {
    return Slidable(
      endActionPane: ActionPane(
        motion: const BehindMotion(),
        children: [
          Padding(
            padding: EdgeInsets.only(left: 137.w),
            child: InkWell(
              onTap: () {
                CustomDialog.delete(
                  context,
                  subTitle: AppStrings.deleteSubTitle,
                  onDelete: onDelete,
                );
              },
              child: SvgPicture.asset(
                AppAssets.svg.binRed,
              ),
            ),
          )
        ],
      ),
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
      ),
    );
  }
}
