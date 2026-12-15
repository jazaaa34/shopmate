import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;


  Future<void> initialize() async {

    NotificationSettings settings =
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint(
      'Notification permission: ${settings.authorizationStatus}',
    );


    try {
      String? token = await _messaging.getToken();

      print('========== FCM TOKEN ==========');
      print(token ?? 'TOKEN IS NULL');
      print('================================');
    } catch (e) {
      print('FCM TOKEN ERROR: $e');
    }


    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      debugPrint('New FCM Token: $newToken');
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground notification: ${message.notification?.title}');
      debugPrint('Message: ${message.notification?.body}');
    });


    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification opened: ${message.notification?.title}');
    });
  }
}