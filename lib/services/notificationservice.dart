// ignore_for_file: prefer_const_constructors

import 'dart:io';
import 'dart:math';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../features/others/view/athlete_notificationsview.dart';
import '../features/others/view/notification_view.dart';
import '../main.dart';
import '../resources/basic_export.dart';

class NotificationServices {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  void firebaseInit(BuildContext context, VoidCallback onNewMessage) {
    // FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    FirebaseMessaging.onMessage.listen((noti) {
      G.Log(
          "When App is Active Notitfication title ${noti.notification!.title}");
      G.Log("When App is Active Notitfication Body ${noti.notification!.body}");
      G.Log("When App is Active Notitfication Payload ${noti.data}");
      onNewMessage.call();

      if (Platform.isIOS) {
        forgroundMessage();
      } else {
        initLocalNotification(context, noti);
        showNotitfication(noti);
      }
    });
  }

  void initLocalNotification(
      BuildContext context, RemoteMessage message) async {
    AndroidInitializationSettings androidInitialization =
        const AndroidInitializationSettings("@mipmap/launcher_icon");
    DarwinInitializationSettings darwinInitialization =
        const DarwinInitializationSettings();
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitialization,
      iOS: darwinInitialization,
    );
    //Handle notification action when app is active
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (payload) =>
          handleMessage(context, message),
    );
  }

  Future<void> showNotitfication(RemoteMessage message) async {
    AndroidNotificationChannel channel = AndroidNotificationChannel(
      Random.secure().nextInt(100000).toString(),
      "High Importance Notification",
      importance: Importance.max,
    );
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      channel.id,
      channel.name,
      importance: Importance.high,
      channelDescription: "My channel description",
      priority: Priority.high,
      ticker: "ticker",
      enableVibration: true,
      icon: '@mipmap/launcher_icon',
      styleInformation: const BigTextStyleInformation(""),
    );
    DarwinNotificationDetails darwinNotificationDetails =
        const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    NotificationDetails notificationDetails = NotificationDetails(
      iOS: darwinNotificationDetails,
      android: androidNotificationDetails,
    );
    // if (message.data['type'].toString() == "chat" && G.isChatOpened ||
    //     message.data['type'].toString() == "friend_request" && G.isNotiOpened) {
    //   G.Log(message);
    // } else {
    //   Future.delayed(
    //     Duration.zero,
    //     () => _flutterLocalNotificationsPlugin.show(
    //       0,
    //       message.notification?.title.toString(),
    //       message.notification?.body.toString(),
    //       notificationDetails,
    //     ),
    //   );handle
    // }
    Future.delayed(
      Duration.zero,
      () => _flutterLocalNotificationsPlugin.show(
        0,
        message.notification?.title.toString(),
        message.notification?.body.toString(),
        notificationDetails,
      ),
    );
  }

  void requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        announcement: true,
        carPlay: true,
        criticalAlert: true,
        provisional: true,
        sound: true);
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      G.Log("User granted permission");
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      G.Log("User granted provisional permission");
    } else {
      // openAppSettings();
      G.Log("User denied permission");
    }
    whenTokenRefresh();
  }

  Future<String> getDeviceToken() async {
    String? token = await messaging.getToken();
    return token ?? "";
  }

  // some time token refreshes run time you have add listen made logic when token refreshes by calling this function
  void whenTokenRefresh() {
    messaging.onTokenRefresh.listen((event) {
      G.Log(event);
    });
  }

  void handleMessage(BuildContext context, [RemoteMessage? message]) {
    // Navigator.pushNamed(context, RouteName.athleteBusinessByCategory);
    G.Log("handle message called");

    G.Log("Notitfication title ${message?.notification?.title}");
    G.Log("Notitfication Body ${message?.notification?.body}");
    G.Log("Notitfication Payload ${message?.data}");
    try {
         if (AppConfig.userType == UserType.athlete) {
      Navigator.push(StaticData.navigatorKey.currentState!.context,
          MaterialPageRoute(builder: (context) => AthleteNotificationsView()));
    }
    else{
        Navigator.push(StaticData.navigatorKey.currentState!.context,
          MaterialPageRoute(builder: (context) => NotificationsView()));
           
    }
     
    } on Exception catch (e) {
      // TODO
      G.Log(e);
    }
  }

  Future<void> setUpInteractMessage(BuildContext context) async {
    // when app is terminated
    await FirebaseMessaging.instance.getInitialMessage().then((value) {
      if (value != null) {
        G.Log("when terminated");
        handleMessage(context, value);
      }
    }).onError((error, stackTrace) {
      G.Log(error);
    });
    // when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      //    if (AppConfig.userType == UserType.athlete) {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => AthleteNotificationsView()));
      // }
      G.Log("when in background");
      handleMessage(context);
    });
  }

  Future forgroundMessage() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }
}
