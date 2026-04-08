import 'dart:async';
import 'dart:io';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/common/util/push_notification_service.dart';
import 'package:capturepro/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_helper_impl.dart';
import 'package:capturepro/app/data/interface_controller/api_interface_controller.dart';
import 'package:capturepro/app/modules/widgets/custom_error_widget.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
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
      FlutterError.onError = (details) {
        FlutterError.dumpErrorToConsole(details);
        Get.printInfo(info: details.stack.toString());
      };
      await _initServices();
      runApp();
    }, (error, stack) {});
  }

  static Future<void> _initServices() async {
    try {
      await _initStorage();
      WidgetsFlutterBinding.ensureInitialized();

      Stripe.publishableKey =
          "pk_test_51R9R0aIWmVScgzFBBGjyvJSvQQycJLRwcVyGwDisLYreI7krP72Vd4m50T1iO1is6ak0WwOWMsIu4a2g0GO373kT00pJaV0t5i";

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

      await Stripe.instance.applySettings();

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

  static void _initScreenPreference() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Transparent status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: AppColors.transparent),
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
