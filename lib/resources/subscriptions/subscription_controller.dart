// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform;
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../features/widgets/dialogs.dart';
import '../../utils/routes/route_name.dart';
import '../app_string.dart';

class SubscriptionController {
  PurchasesConfiguration? configuration;
  Offerings? offerings;
  LogInResult? result;
  EntitlementInfo? currenIdentifier;
  Future<void> initPlatformState() async {
    await Purchases.setLogLevel(LogLevel.debug);
    if (Platform.isAndroid) {
      configuration = PurchasesConfiguration("goog_NTiSqNTsgUdlGZzPAYORFyDAMaC");
    } else if (Platform.isIOS) {
      configuration = PurchasesConfiguration("appl_MuMEsdFqirfvLtliNCnAHVhkhhp");
    }
    await Purchases.configure(configuration!);
    // await getOffering();
    log(configuration.toString(), name: "initPlatformState");
  }

  Future<void> loginWithReveueCat(String id) async {
    try {
      LogInResult result = await Purchases.logIn(id);
      log(result.toString(), name: "loginWithReveueCat");
      getOffering();
    } on PlatformException catch (e) {
      log(e.toString());
    }
  }

  Future<void> getOffering() async {
    try {
      offerings = await Purchases.getOfferings();
      if (offerings!.current != null) {
        log(offerings!.current!.availablePackages[0].storeProduct.toString());
      }
    } on PlatformException catch (e) {
      log(e.toString());
    }
  }

  Future<CustomerInfo?> getCustomerInfo() async {
    try {
      await initPlatformState();
      var cus = await Purchases.getCustomerInfo();
      return cus;
    } on PlatformException catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<List<MapEntry<String, EntitlementInfo>>?> getCurrentSuscription() async {
    try {
      CustomerInfo? customerInfo = await getCustomerInfo();
      var activeEntitle = customerInfo!.entitlements.active.entries;
      if (activeEntitle.isEmpty) {
        currenIdentifier = null;
        return null;
      } else {
        return activeEntitle.toList(); // Convert Iterable to List
      }
    } on PlatformException catch (e) {
      log(e.toString(), name: "Catch");
      return null;
    }
  }

  Future<void> purchaseSubscription(Package package, BuildContext context) async {
    try {
      var sds = await Purchases.purchasePackage(package);
      if (sds.entitlements.active.isNotEmpty) {
        Navigator.pop(context);
        CustomDialog.successDialog(
          context,
          buttonText: AppStrings.goBack,
          onTap: () {
            Navigator.pop(context);
            Navigator.pop(context);
            Navigator.pop(context);
          },
        );
      }
    } on PlatformException catch (e) {
      Navigator.pop(context);
      var errorCode = PurchasesErrorHelper.getErrorCode(e);
      if (errorCode != PurchasesErrorCode.purchaseCancelledError) {
        log(e.toString());
      }
    }
  }

  Future<void> fetchAndPurchaseSubscription(int index, BuildContext context) async {
    // await getOffering();
    if (offerings != null && offerings!.current != null) {
      // Assuming we want the first package in the current offering
      Package package = offerings!.current!.availablePackages[index];
      await purchaseSubscription(package, context);
    } else {
      log('No offerings available', name: "fetchAndPurchaseSubscription");
    }
  }

  Future<void> logout() async {
    try {
      final result = await Purchases.logOut();
      log("logout with ReveueCat ${result.toJson()}");
    } on PlatformException catch (e) {
      log(e.toString());
    }
  }
}
