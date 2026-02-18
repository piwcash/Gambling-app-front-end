import 'dart:developer';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Logger
void printLog(dynamic msg, {String fun = ""}) {
  _printLog(' $fun=> ${msg.toString()}');
}

void functionLog({required dynamic msg, required dynamic fun}) {
  _printLog("${fun.toString()} ::==> ${msg.toString()}");
}

void _printLog(dynamic msg, {String name = "Riverpod"}) {
  if (kDebugMode) {
    log(msg.toString(), name: name);
  }
}

// Spacer
SizedBox yHeight(double height) {
  return SizedBox(height: height);
}

SizedBox xWidth(double width) {
  return SizedBox(width: width);
}

final passwordRegex = RegExp(
  r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_\-+=<>/|{}\[\]~`]).{8,}$',
);

Future<DateTime?> showCustomDatePicker(
  BuildContext context,
  bool isDob, {
  required DateTime initialDate,
}) {
  final DateTime now = DateTime.now();
  final DateTime eighteenYearsAgo = DateTime(now.year, now.month, now.day);

  final DateTime firstDate = isDob ? DateTime(1970) : now;
  final DateTime lastDate = isDob
      ? eighteenYearsAgo
      : now.add(const Duration(days: 365));

  // Ensure initialDate is within the valid range
  DateTime safeInitialDate = initialDate;
  if (safeInitialDate.isBefore(firstDate)) safeInitialDate = firstDate;
  if (safeInitialDate.isAfter(lastDate)) safeInitialDate = lastDate;

  return showDatePicker(
    context: context,
    initialDate: safeInitialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.blue1447E6,
            onPrimary: AppColors.white,
            onSurface: AppColors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: AppColors.amaranth),
          ),
        ),
        child: child!,
      );
    },
  );
}

Future<TimeOfDay?> showCustomTimePicker(BuildContext context) {
  return showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.blue1447E6,
            onPrimary: AppColors.white,
            onSurface: AppColors.amaranth,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: AppColors.green00C951),
          ),
        ),
        child: child!,
      );
    },
  );
}
