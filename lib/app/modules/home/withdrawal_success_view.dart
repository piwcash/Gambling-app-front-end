import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';

class WithdrawalSuccessView extends GetView<HomeController> {
  const WithdrawalSuccessView({super.key});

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
                  text: 'Withdrawal Request \nSubmit!',
                  color: AppColors.whiteFCFDFD,
                  textSize: 29.spMin,
                  fontWeight: FontWeight.w700,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.08,
                ),
                yHeight(8.h),
                AppText(
                  text:
                      'Your withdrawal of \$500 has been summited\nsuccessfully.',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
                yHeight(18.h),
                const _PaymentDetailCard(),
                yHeight(18.h),
                AppText(
                  text: 'Processing time 1-3 business days',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
                yHeight(18.h),
                CommonButton(
                  title: 'Done',
                  onPressed: () async {
                    Get.back();
                    if (Get.isRegistered<MoreController>()) {
                      await Get.find<MoreController>().fetchProfile();
                    }
                  },
                ),
                yHeight(15.h),
                CommonButton(
                  title: 'View Transaction History',
                  backgroundColor: AppColors.transparent,
                  borderColor: AppColors.doveGray,
                  onPressed: () async {
                    Get.back();
                    Get.back();
                    if (Get.isRegistered<MoreController>()) {
                      await Get.find<MoreController>().fetchProfile();
                    }
                  },
                ),
                const Spacer(flex: 31),
              ],
            ),
          ),
        ],
      ),
    );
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
          _PaymentDetailRow(
            label: 'Withdrawal Amount',
            value: receipt.amountPaid,
          ),
          _PaymentDetailRow(
            label: 'Plateform Fee(%)',
            value: receipt.platformFee,
            valueColor: AppColors.redFF2C32,
          ),
          _PaymentDetailRow(
            label: 'You will receive',
            value: receipt.amountReceived,
            valueColor: AppColors.green00C951,
          ),
          Divider(color: AppColors.black364153, thickness: 2),
          _PaymentDetailRow(
            label: 'Transaction ID',
            value: receipt.transactionId,
          ),
          _PaymentDetailRow(
            label: 'Status',
            value: receipt.status,
            valueColor: AppColors.yellowFDC700,
          ),
        ],
      ),
    );
  }

  _PaymentReceipt _paymentReceiptFromArguments() {
    final arguments = Get.arguments;
    if (arguments is Map) {
      return _PaymentReceipt.fromMap(arguments);
    }
    return const _PaymentReceipt();
  }
}

class _PaymentReceipt {
  final String amountPaid;
  final String platformFee;
  final String amountReceived;
  final String transactionId;
  final String status;

  const _PaymentReceipt({
    this.amountPaid = r'$500.00',
    this.platformFee = r'$25.00',
    this.amountReceived = r'$475.00',
    this.transactionId = 'HGJH534534',
    this.status = 'Pending',
  });

  factory _PaymentReceipt.fromMap(Map receipt) {
    return _PaymentReceipt(
      amountPaid: _formatAmount(receipt['amount'], receipt['currency']),
      platformFee: _formatAmount(receipt['admin_fee'], receipt['currency']),
      amountReceived: _formatAmount(
        receipt['amount_transferred'],
        receipt['currency'],
      ),
      transactionId:
          receipt['transaction_reference']?.toString() ??
          receipt['transaction_id']?.toString() ??
          'HGJH534534',
      status: _formatStatus(receipt['status']),
    );
  }

  static String _formatAmount(dynamic amount, String? currency) {
    final value = double.tryParse(amount?.toString() ?? '');
    if (value == null) return r'$2.00';

    final symbol = currency?.toUpperCase() == 'USD' ? r'$' : '';
    return '$symbol${value.toStringAsFixed(2)}';
  }

  static String _formatStatus(dynamic status) {
    final value = status?.toString().trim() ?? '';
    if (value.isEmpty) return 'Pending';

    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }
}

class _PaymentDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _PaymentDetailRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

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
              color: valueColor ?? AppColors.whiteFCFDFD,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyManrope,
              textAlign: TextAlign.right,
              maxlines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
