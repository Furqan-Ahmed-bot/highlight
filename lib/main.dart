// ignore_for_file: prefer_interpolation_to_compose_strings

import 'dart:developer';

import 'package:highlight/resources/basic_export.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'services/notificationServices.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await ScreenUtil.ensureScreenSize();
//   // WidgetsFlutterBinding.ensureInitialized();

//   runApp(const ProviderScope(child: MyApp()));
//   Stripe.publishableKey =
//       'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';
// }

@pragma('vm:entry-point')

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
         FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  gettoken();

     await ScreenUtil.ensureScreenSize();

    // FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  runApp(const ProviderScope(child: MyApp()));
     Stripe.publishableKey =
      'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';
  } on Exception catch (e) {
    log("Firebase initialization error");
  }
}

gettoken() {
  FireBaseNotificationServices notificationServices = FireBaseNotificationServices();
  notificationServices.getDeviceToken().then((value) {
    print("fcmToken: " + value);
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, c) {
        return MaterialApp(
          theme: AppTheme.themeData,
          title: 'Highlight',
          onGenerateRoute: (settings) => Routes.onGenerateRoute(settings),
          debugShowCheckedModeBanner: false,
          initialRoute: RouteName.splash,
        );
      },
    );
  }
}
