import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteMyWalletView extends ConsumerWidget {
  const AthleteMyWalletView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletController = ref.read(athleteWalletPovider.notifier);

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.myWallet,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        child: Column(
          children: [
            buildWalletBalanceCard(
              context,
              balance: '\$15,658.2',
              onTransfer: () {
                Navigator.pushNamed(
                  context,
                  RouteName.athleteSelectBank,
                );
              },
            ),
            buildTransctions(context),
          ],
        ),
      ),
    );
  }

  Widget buildWalletBalanceCard(context,
      {required String balance, VoidCallback? onTransfer}) {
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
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
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                7.r,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withOpacity(0.35),
                  offset: const Offset(0, 18),
                  blurRadius: 20,
                  spreadRadius: -12,
                )
              ],
            ),
            child: ElevatedButton(
              onPressed: onTransfer,
              style: ElevatedButton.styleFrom(
                  minimumSize: Size(117.w, 50.h),
                  maximumSize: Size(117.w, 50.h),
                  backgroundColor: colors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      7.r,
                    ),
                  ),
                  side: BorderSide(
                    color: colors.onPrimary.withOpacity(0.1),
                  )),
              child: Text(
                AppStrings.transfer,
                style: textStyles.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTransctions(context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          vertical: 30.h,
        ),
        itemBuilder: (_, i) => transactionTile(context),
        separatorBuilder: (_, i) => Divider(
          height: 26.h,
          thickness: 1.h,
          color: const Color(0XFF03384C),
        ),
        itemCount: 6,
      ),
    );
  }

  Widget transactionTile(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 60.h,
              width: 60.w,
              child: Image.asset(
                AppAssets.images.usaBig,
                fit: BoxFit.cover,
              ),
            ),
            11.w.horizontalSpace,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.transfer,
                  style: textStyles.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                9.h.verticalSpace,
                Text(
                  'Aug 25, 2022 | 10:00 AM',
                  style: textStyles.labelSmall,
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ' \$32.00',
              style: textStyles.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            9.h.verticalSpace,
            Text(
              'Credit',
              style: textStyles.labelSmall,
            ),
          ],
        ),
      ],
    );
  }
}
