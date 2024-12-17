// ignore_for_file: unnecessary_string_interpolations

import 'dart:developer';
import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BusinessMySubscriptionView extends StatefulWidget {
  const BusinessMySubscriptionView({super.key});

  @override
  State<BusinessMySubscriptionView> createState() => _BusinessMySubscriptionViewState();
}

class _BusinessMySubscriptionViewState extends State<BusinessMySubscriptionView> {
  var getSubscriptions;
  bool isloading = false;
  @override
  void initState() {
    getCurrentSubscription();

    super.initState();
  }

  getCurrentSubscription() async {
    isloading = true;
    getSubscriptions = await subscriptionController.getCurrentSuscription();
    if (getSubscriptions == null || getSubscriptions.isEmpty) {
      setState(() {
        isloading = false;
      });
      log("No active entitlements found.", name: "Subscription");

      return;
    }
    log(getSubscriptions.toString());
    // Iterate over the list of MapEntry
    getSubscriptions.forEach((entry) {
      log(entry.key, name: "Current Key"); // The key of the MapEntry
      log(entry.value.identifier, name: "Current Identifier"); // Access EntitlementInfo properties
    });

    setState(() {
      isloading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.mySubscription,
      ),
      body: isloading == true
          ? Utils.spinkit
          : getSubscriptions == null
              ? Center(child: Text('No Subscription Purchased'))
              : Column(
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
            value: '${getSubscriptions.first.value.latestPurchaseDate.split("T")[0]}',
          ),
          detailRow(
            context,
            title: 'Payment Method',
            value: '${getSubscriptions.first.value.store.toString() == "Store.appStore" ? "App Store" : "Play Store"}',
          ),
          detailRow(
            context,
            title: 'Status',
            value: '${getSubscriptions.first.value.isActive ? 'Active' : "In-Active"}',
          ),
          detailRow(
            context,
            title: 'Subscribe Type',
            value:
                '${Platform.isAndroid ? getSubscriptions.first.value.productPlanIdentifier.split('-').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ') : getSubscriptions.first.value.productIdentifier}',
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
