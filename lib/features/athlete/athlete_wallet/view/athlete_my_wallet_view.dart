// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:highlight/resources/basic_export.dart';
import 'package:intl/intl.dart';

import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../provider/athlete_wallet_provider.dart';

class AthleteMyWalletView extends ConsumerWidget {
  const AthleteMyWalletView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final getFunds = ref.watch(getAllBalance);
    final user = ref.watch(athleteCreateProfileProvider).atheletedata;

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.myWallet,
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
            vertical: 30.h,
          ),
          child: getFunds.when(
            data: (data) => Column(
              children: [
                buildWalletBalanceCard(
                  context,
                  balance: '\$${data['walletBalance']}',
                  onTransfer: () {
                    if (user!.isStripeVerified == false) {
                      ref.read(athleteWalletPovider.notifier).connectStripe(context);
                    } else {
                      G.widthdrawbalance = data['walletBalance'];
                      Navigator.pushNamed(
                        context,
                        RouteName.athleteSelectBank,
                      );
                    }
                  },
                ),
                buildTransctions(context, data['transactions']),
              ],
            ),
            error: (error, stackTrace) => Center(
              child: Text(
                error.toString(),
              ),
            ),
            loading: () => Center(
              child: Utils.spinkitCircle(
                size: 50,
              ),
            ),
          )),
    );
  }

  Widget buildWalletBalanceCard(BuildContext context, {required String balance, VoidCallback? onTransfer}) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;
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
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  7.r,
                ),
                boxShadow: [
                  BoxShadow(
                    color: context.primary.withOpacity(0.35),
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
                    backgroundColor: context.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        7.r,
                      ),
                    ),
                    side: BorderSide(
                      color: context.onPrimary.withOpacity(0.1),
                    )),
                child: Text(
                  user!.isStripeVerified == false ? 'Connect' : AppStrings.transfer,
                  style: context.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget buildTransctions(BuildContext context, data) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          vertical: 30.h,
        ),
        itemBuilder: (_, i) => transactionTile(context, data[i]),
        separatorBuilder: (_, i) => Divider(
          height: 26.h,
          thickness: 1.h,
          color: const Color(0XFF03384C),
        ),
        itemCount: data.length,
      ),
    );
  }

  Widget transactionTile(BuildContext context, data) {
    DateTime parsedDateTime = DateTime.parse(data['createdAt']);

    // Format the date and time separately
    String formattedDate = DateFormat('yyyy-MM-dd').format(parsedDateTime); // e.g., 2024-01-01
    String formattedTime = DateFormat('HH:mm:a').format(parsedDateTime);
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
                  '${data['transactionType']}',
                  style: context.titleMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                9.h.verticalSpace,
                Text(
                  '${formattedDate} | ${formattedTime}',
                  style: context.labelSmall,
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '\$ ${data['amount']}',
              style: context.titleMedium.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            9.h.verticalSpace,
            Text(
              '${data['transactionType']}',
              style: context.labelSmall,
            ),
            Text(
              '(-${data['source']['platformFees']})',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }
}
