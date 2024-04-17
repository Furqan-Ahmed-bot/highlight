import 'package:highlight/resources/basic_export.dart';

class BusinessMySubscriptionView extends StatelessWidget {
  const BusinessMySubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.mySubscription,
      ),
      body: Column(
        children: [
          mySubscriptionCard(context),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomTextButton(
              onTap: () => Navigator.popUntil(
                context,
                (route) => route.isFirst,
              ),
              bgColor: context.onPrimary,
              bdColor: context.primary,
              shadowColor: context.surface.withOpacity(0.1),
              text: AppStrings.unsubscribe,
            ),
            20.h.verticalSpace,
            CustomTextButton(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteName.businessSubscription,
                );
              },
              bgColor: context.primary,
              text: AppStrings.upgradePackage,
            ),
          ],
        ),
      ),
    );
  }

  Widget mySubscriptionCard(BuildContext context) {
    return Container(
      margin: [34.h, 24.w].symetricPad(),
      padding: 15.w.horizontalPad(),
      decoration: G.cardDecoration1(context),
      child: Column(
        children: [
          30.h.verticalSpace,
          detailRow(
            context,
            title: 'Subscribe Date',
            value: 'August 01, 2023',
          ),
          detailRow(
            context,
            title: 'Renew Date',
            value: 'January 31, 2024',
          ),
          detailRow(
            context,
            title: 'Amount',
            value: 'USD \$30.00',
          ),
          detailRow(
            context,
            title: 'Payment Method',
            value: 'Apply Pay',
          ),
          detailRow(
            context,
            title: 'Status',
            value: 'Active',
          ),
          15.h.verticalSpace,
        ],
      ),
    );
  }

  Widget detailRow(
    BuildContext context, {
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: context.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              value,
              style: context.titleMedium.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        G.divider(
          context,
          h: 27.h,
          color: context.outline,
          thickness: 1,
        ),
      ],
    );
  }
}
