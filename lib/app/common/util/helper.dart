import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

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

String? validateSignupPassword(String value) {
  final passwordPattern = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[^A-Za-z0-9\s]).{8,}$',
  );

  if (value.isEmpty) {
    return AppStrings.passwordCantBeEmpty;
  } else if (!passwordPattern.hasMatch(value)) {
    return 'Password must be at least 8 characters and include one uppercase letter, one lowercase letter, and one special character.';
  }

  return null;
}

void showSignupError(String message) {
  Get.snackbar('Error', message, colorText: AppColors.white);
}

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

String intFormat(num value) {
  final formatter = NumberFormat('#,##0', 'en_US');
  return formatter.format(value);
}

String dateMonthFormat(String dateString) {
  final inputFormat = DateFormat('MM-dd-yyyy');
  final date = inputFormat.parse(dateString);
  final outputFormat = DateFormat('EEEE, MMMM d, yyyy');
  return outputFormat.format(date);
}

String completeAt(String dateString) {
  final inputFormat = DateFormat('MM-dd-yyyy');
  final date = inputFormat.parse(dateString);

  final outputFormat = DateFormat('d MMMM, yyyy');
  return outputFormat.format(date);
}

/// Converts any date string from MM-dd-yyyy to yyyy-MM-dd
String formatToAPIDate(String dateString) {
  return DateFormat(
    'yyyy-MM-dd',
  ).format(DateFormat('MM-dd-yyyy').parse(dateString));
}

String timeAgoChat(String time) {
  if (time.isNotEmpty && time != "null") {
    final normalizedTime = time.trim();
    final hasTimezone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
    ).hasMatch(normalizedTime);
    final parseValue = hasTimezone
        ? normalizedTime
        : '${normalizedTime.replaceFirst(' ', 'T')}Z';
    DateTime date = DateTime.parse(parseValue).toLocal();
    var now = DateTime.now();
    var difference = now.difference(date);
    if (difference.isNegative) {
      return "just now";
    } else if (difference.inSeconds == 0) {
      return "just now";
    } else if (difference.inSeconds < 60) {
      return "${difference.inSeconds} sec ago";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} min ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hours ago";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else if (difference.inDays < 30) {
      return "${difference.inDays} days ago";
    } else {
      var dateFormatLog = DateFormat('yyyy-MM-dd');
      return dateFormatLog.format(date);
    }
  }
  return "";
}

String formatDeadline(String? date) {
  // Check if date is null or empty
  if (date == null || date.trim().isEmpty) return "N/A";

  try {
    final parsedDate = DateTime.parse(date);
    return DateFormat("MMM dd, yyyy").format(parsedDate);
  } catch (e) {
    // If parsing fails (invalid format), return a fallback
    return "Invalid date";
  }
}

String formatStringNumber(String value) {
  debugPrint(value);
  final number = int.tryParse(value) ?? 0;
  return NumberFormat('#,###').format(number);
}

String formatChatTime(String? time) {
  if (time == null || time.isEmpty) return "";

  DateTime dateTime = DateTime.parse(time).toLocal();
  return DateFormat('h:mm a').format(dateTime);
}

String formatDateSplash(String date) {
  DateTime dateTime = DateTime.parse(date);
  return DateFormat('dd/MM/yyyy').format(dateTime);
}

String dateFormatSlash(String date) {
  DateTime dateTime = DateTime.parse(date);
  return DateFormat('yyy-MM-dd').format(dateTime);
}

int extractNumber(String text) {
  final match = RegExp(r'\d+').firstMatch(text);
  return match != null ? int.parse(match.group(0)!) : 0;
}

String formatDateTime(String dateString) {
  final dateTime = DateTime.parse(dateString);
  return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
}
