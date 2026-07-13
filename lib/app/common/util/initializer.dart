import 'dart:async';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common/util/push_notification_service.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_helper_impl.dart';
import 'package:sportbetting/app/data/interface_controller/api_interface_controller.dart';
import 'package:sportbetting/app/common_widget/custom_error_widget.dart';
import 'package:sportbetting/firebase_options.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );
  } catch (_) {}
  printLog("Background notification received: ${message.messageId}");
}

abstract class Initializer {
  static void init(VoidCallback runApp) {
    ErrorWidget.builder = (errorDetails) {
      return CustomErrorWidget(message: errorDetails.exceptionAsString());
    };

    runZonedGuarded(() async {
      WidgetsFlutterBinding.ensureInitialized();
      _initScreenPreference();
      FlutterError.onError = (details) {
        FlutterError.dumpErrorToConsole(details);
        Get.printInfo(info: details.stack.toString());
      };
      await _initStorage();
      await _initStripe();
      // await _initServices();
      runApp();
    }, (error, stack) {});
  }

  static Future<void> initServices() async {
    try {
      await _initStorage();
      WidgetsFlutterBinding.ensureInitialized();

      if (Platform.isAndroid) {
        await Firebase.initializeApp(
          name: "capturepro",
          options: DefaultFirebaseOptions.currentPlatform,
        );
      } else {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }

      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      await PushNotificationService.init();
      _initScreenPreference();
    } catch (err) {
      rethrow;
    }
  }

  static Future<void> _initStorage() async {
    await GetStorage.init();
  }

  static Future<void> _initStripe() async {
    Stripe.publishableKey = Constants.stripePublishableKey;
    await Stripe.instance.applySettings();
  }

  static void _initScreenPreference() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Transparent status bar with white status icons.
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }
}

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiHelper>(ApiHelperImpl(), permanent: true);
    Get.lazyPut<ApiInterfaceController>(() => ApiInterfaceController());
  }
}
