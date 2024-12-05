// ignore_for_file: prefer_interpolation_to_compose_strings, unused_catch_clause, avoid_print

import 'dart:developer';
import 'package:highlight/resources/basic_export.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'features/others/provider/notification_count_provider.dart';
import 'features/others/provider/notification_provider.dart';
import 'resources/subscriptions/subscription_controller.dart';
import 'services/notificationServices.dart';
import 'services/notificationservice.dart';

//abc
@pragma("vm:entry-point")
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp();
  G.Log("From Main Notitfication Title ${message.notification!.title}");
  G.Log("From Main Notitfication Body ${message.notification!.body}");
  G.Log("From Main Notitfication Payload ${message.data}");
}

class StaticData {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    FirebaseMessaging.instance.getToken().then((value) {
      G.fcmToken = value!;
      log('fcmtokenMAIN abcd ' + G.fcmToken.toString());
    });

    await ScreenUtil.ensureScreenSize();
    Stripe.publishableKey = 'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';

    subscriptionController = SubscriptionController();
    subscriptionController.initPlatformState();
    runApp(const ProviderScope(child: MyApp()));
  } on Exception catch (e) {
    log("Firebase initialization error");
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  final NotificationServices noti = NotificationServices();

  @override
  void didChangeDependencies() {
    // LocalNotificationService.initialize(context);

    noti.requestNotificationPermission();
    noti.firebaseInit(context, () {
      // notificationCount +=1;
      ref.read(notificationProvider.notifier).increaseNotificaionCount();
    });
    noti.setUpInteractMessage(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, c) {
        return MaterialApp(
          navigatorKey: StaticData.navigatorKey,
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
