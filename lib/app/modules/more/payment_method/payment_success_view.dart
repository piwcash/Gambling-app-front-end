import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/dashboard/dashboard_controller.dart';
import 'package:sportbetting/app/modules/more/payment_method/payment_method_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class PaymentSuccessView extends GetView<PaymentMethodController> {
  const PaymentSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            child: AppAssets.imagesCelerbrate.png(
              fit: BoxFit.contain,
              width: context.width,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 31.w),
            child: Column(
              children: [
                const Spacer(flex: 25),
                AppAssets.iconsStarTick.svg(width: 75.w, height: 75.w),
                yHeight(18.h),
                AppText(
                  text: 'Your Payment Was \nSuccessful!',
                  color: AppColors.whiteFCFDFD,
                  textSize: 29.spMin,
                  fontWeight: FontWeight.w700,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.08,
                ),
                yHeight(8.h),
                AppText(
                  text: 'Your votes have been added to your account.',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
                yHeight(18.h),
                const _PaymentDetailCard(),
                yHeight(18.h),
                CommonButton(title: 'Go To Home', onPressed: _goToHome),
                const Spacer(flex: 31),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _goToHome() async {
    if (Get.isRegistered<MoreController>()) {
      await Get.find<MoreController>().fetchProfile();
    }

    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().selectedIndex.value = 0;
      Get.until((route) => route.settings.name == Routes.DASHBOARD);
      return;
    }

    Get.offAllNamed(Routes.DASHBOARD);
  }
}

class _PaymentDetailCard extends StatelessWidget {
  const _PaymentDetailCard();

  @override
  Widget build(BuildContext context) {
    final receipt = _paymentReceiptFromArguments();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.black1C2024.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.whiteFCFDFD.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [
          _PaymentDetailRow(label: 'Amount Paid', value: receipt.amountPaid),
          _PaymentDetailRow(
            label: 'Transaction ID',
            value: receipt.transactionId,
          ),

          _PaymentDetailRow(label: 'Date & Time', value: receipt.dateTime),
        ],
      ),
    );
  }

  _PaymentReceipt _paymentReceiptFromArguments() {
    final arguments = Get.arguments;
    if (arguments is Map) {
      return _PaymentReceipt.fromMap(arguments);
    }
    return _PaymentReceipt();
  }
}

class _PaymentReceipt {
  final String amountPaid;
  final String transactionId;
  final String dateTime;

  _PaymentReceipt({
    this.amountPaid = r'$2.00',
    this.transactionId = 'HGJH534534',
    String? dateTime,
  }) : dateTime = dateTime ?? _formatDateTime(null);

  factory _PaymentReceipt.fromMap(Map receipt) {
    return _PaymentReceipt(
      amountPaid: _formatAmount(
        receipt['amount_paid'],
        receipt['currency']?.toString(),
      ),
      transactionId:
          receipt['transaction_reference']?.toString() ??
          receipt['transaction_id']?.toString() ??
          'HGJH534534',
      dateTime: _formatDateTime(
        receipt['date_time'] ??
            receipt['created_at'] ??
            receipt['updated_at'] ??
            receipt['createdAt'] ??
            receipt['updatedAt'],
      ),
    );
  }

  static String _formatAmount(dynamic amount, String? currency) {
    final value = double.tryParse(amount?.toString() ?? '');
    if (value == null) return r'$2.00';

    final symbol = currency?.toUpperCase() == 'USD' ? r'$' : '';
    return '$symbol${value.toStringAsFixed(2)}';
  }

  static String _formatDateTime(dynamic dateTime) {
    final value = dateTime?.toString().trim() ?? '';
    if (value.isEmpty) {
      return DateFormat('MMMM d, yyyy | h:mm a').format(DateTime.now());
    }

    final parsedDate = DateTime.tryParse(value);
    if (parsedDate == null) return value;

    final utcDateTime = parsedDate.isUtc
        ? parsedDate
        : DateTime.utc(
            parsedDate.year,
            parsedDate.month,
            parsedDate.day,
            parsedDate.hour,
            parsedDate.minute,
            parsedDate.second,
          );
    final easternDateTime = utcDateTime.add(
      Duration(hours: _isEasternDaylightTime(utcDateTime) ? -4 : -5),
    );

    return DateFormat('MMMM d, yyyy | h:mm a').format(easternDateTime);
  }

  static bool _isEasternDaylightTime(DateTime utcDateTime) {
    final dstStart = _secondSundayOfMarchUtc(utcDateTime.year);
    final dstEnd = _firstSundayOfNovemberUtc(utcDateTime.year);

    return !utcDateTime.isBefore(dstStart) && utcDateTime.isBefore(dstEnd);
  }

  static DateTime _secondSundayOfMarchUtc(int year) {
    final marchFirst = DateTime.utc(year, DateTime.march);
    final daysUntilSunday = (DateTime.sunday - marchFirst.weekday + 7) % 7;
    final firstSunday = marchFirst.add(Duration(days: daysUntilSunday));
    final secondSunday = firstSunday.add(const Duration(days: 7));

    return DateTime.utc(year, DateTime.march, secondSunday.day, 7);
  }

  static DateTime _firstSundayOfNovemberUtc(int year) {
    final novemberFirst = DateTime.utc(year, DateTime.november);
    final daysUntilSunday = (DateTime.sunday - novemberFirst.weekday + 7) % 7;
    final firstSunday = novemberFirst.add(Duration(days: daysUntilSunday));

    return DateTime.utc(year, DateTime.november, firstSunday.day, 6);
  }
}

class _PaymentDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _PaymentDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: AppText(
              text: label,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
          ),
          Flexible(
            child: AppText(
              text: value,
              color: AppColors.whiteFCFDFD,
              fontWeight: FontWeight.w600,
              fontFamily: AppStrings.fontFamilyManrope,
              textAlign: TextAlign.right,
              textSize: 14.spMin,
              maxlines: 2,
              lineHeight: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
