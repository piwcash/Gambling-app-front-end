import 'dart:async';
import 'dart:io' show Platform;
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class BottomSheetCommon {
  static void showSheet(
    Widget widget, {
    required BuildContext context,
    FutureOr<void> Function(dynamic)? then,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final sheetContent = SingleChildScrollView(
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(23.0),
                  topRight: Radius.circular(23.0),
                ),
              ),
              child: Wrap(children: [widget]),
            ),
          ),
        );

        // ✅ Apply SafeArea only for Android
        return Platform.isAndroid
            ? SafeArea(child: sheetContent)
            : sheetContent;
      },
    ).then((value) {
      if (then != null) {
        then(value);
      }
    });
  }
}
