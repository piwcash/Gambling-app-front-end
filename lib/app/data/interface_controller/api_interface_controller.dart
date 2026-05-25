import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';

class ApiInterfaceController extends GetxController {
  ApiError? error;

  VoidCallback? retry;

  void onRetryTap() {
    error = null;
    retry?.call();
    update();
  }
}
