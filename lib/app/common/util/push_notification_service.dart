import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/util/helper.dart';

class PushNotificationService {
  PushNotificationService._();

  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static bool _isInitialized = false;

  static Future<void> init() async {
    if (_isInitialized) return;

    await _requestPermission();
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageTap);

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageTap(initialMessage);
    }

    await _cacheLatestToken();
    _messaging.onTokenRefresh.listen((token) {
      Storage.saveValue(Constants.fcmToken, token);
      printLog("FCM token refreshed: $token");
    });

    _isInitialized = true;
  }

  static Future<void> _requestPermission() async {
    if (Platform.isIOS) {
      await _messaging.requestPermission(alert: true, badge: true, sound: true);
      return;
    }

    if (Platform.isAndroid) {
      await _messaging.requestPermission(alert: true, badge: true, sound: true);
    }
  }

  static Future<void> _cacheLatestToken() async {
    final token = await _messaging.getToken();
    if (token != null && token.isNotEmpty) {
      await Storage.saveValue(Constants.fcmToken, token);
      printLog("FCM token generated: $token");
    }
  }

  static Future<String> getFcmToken() async {
    final cachedToken = Storage.getValue<String>(Constants.fcmToken);
    if (cachedToken != null && cachedToken.isNotEmpty) {
      return cachedToken;
    }

    final token = await _messaging.getToken();
    if (token != null && token.isNotEmpty) {
      await Storage.saveValue(Constants.fcmToken, token);
      return token;
    }

    return "";
  }

  static void _handleForegroundMessage(RemoteMessage message) {
    printLog(
      "Foreground notification: ${message.notification?.title} | ${message.notification?.body}",
    );

    final title = message.notification?.title;
    final body = message.notification?.body;

    // iOS already displays a system banner in foreground because
    // setForegroundNotificationPresentationOptions(alert: true) is enabled.
    // Avoid showing an extra in-app snackbar there.
    if (Platform.isIOS) return;

    if ((title != null && title.isNotEmpty) ||
        (body != null && body.isNotEmpty)) {
      Get.snackbar(title ?? "Notification", body ?? "");
    }
  }

  static void _handleMessageTap(RemoteMessage message) {
    printLog("Notification opened app: ${message.data}");
  }
}
