import 'dart:async';
import 'dart:io';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/firebase_option.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_helper_impl.dart';
import 'package:capturepro/app/data/interface_controller/api_interface_controller.dart';
import 'package:capturepro/app/modules/widgets/custom_error_widget.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

abstract class Initializer {
  static void init(VoidCallback runApp) {
    ErrorWidget.builder = (errorDetails) {
      return CustomErrorWidget(message: errorDetails.exceptionAsString());
    };

    runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();
        FlutterError.onError = (details) {
          FlutterError.dumpErrorToConsole(details);
          Get.printInfo(info: details.stack.toString());
        };
        await _initServices();
        runApp();
      },
      (error, stack) {
        Get.printInfo(info: 'runZonedGuarded: ${error.toString()}');
      },
    );
  }

  static Future<void> _initServices() async {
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
      // 👇 ADD THIS AFTER FIREBASE INITIALIZATION
      FirebaseAuth.instance.authStateChanges().listen((user) {
        if (user == null) {
          print("🔴 User is currently signed out");
        } else {
          print("🟢 User signed in: ${user.email}");
          print("UID: ${user.uid}");
        }
      });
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
