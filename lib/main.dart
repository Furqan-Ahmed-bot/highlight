// ignore_for_file: prefer_interpolation_to_compose_strings, unused_catch_clause, avoid_print

import 'dart:developer';
import 'package:highlight/resources/basic_export.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'features/others/provider/notification_count_provider.dart';
import 'features/others/provider/notification_provider.dart';
import 'services/notificationServices.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await ScreenUtil.ensureScreenSize();
//   // WidgetsFlutterBinding.ensureInitialized();

//   runApp(const ProviderScope(child: MyApp()));
//   Stripe.publishableKey =
//       'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';
// }

Future<void> backgroundHandler(RemoteMessage message) async {
  print(message.data.toString());
  print(message.notification!.title);
}

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
    LocalNotificationService.initialize();
    LocalNotificationService.requestPermissionForIOS();
    final container = ProviderContainer();
    FirebaseMessaging.instance.getToken().then((value) {
      G.fcmToken = value!;
      log('fcmtokenMAIN abcd ' + G.fcmToken.toString());
    });

    await ScreenUtil.ensureScreenSize();

    // FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    runApp(const ProviderScope(child: MyApp()));

    Stripe.publishableKey =
        'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';

    FirebaseMessaging.instance.getInitialMessage().then(
      (message) {
        print("FirebaseMessaging.instance.getInitialMessage");
        if (message != null) {
          print("New Notification");
          
        }
      },
    );
    FirebaseMessaging.onMessage.listen(
      (message) {
        print("FirebaseMessaging.onMessage.listen");
        G.notificationCount++;
         container.read(notificationProvider.notifier).increaseNotificaionCount(1);
      },
    );
    // 3. This method only call when App in background and not terminated(not closed)
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Foreground');
       container.read(notificationProvider.notifier).increaseNotificaionCount(1);
    });
  } on Exception catch (e) {
    log("Firebase initialization error");
  }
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
