import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class CheckTokenView extends StatelessWidget {
  const CheckTokenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(10.h),
              const CommonHeader(title: 'Check Tokens'),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 33.h),
                  child: Column(
                    children: [
                      yHeight(40.h),
                      const _TokenWalletIcon(),
                      yHeight(24.h),
                      AppText(
                        text: 'Insufficient Tokens',
                        textSize: 22.spMin,
                        fontWeight: FontWeight.w700,
                        color: AppColors.whiteFCFDFD,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textAlign: TextAlign.center,
                      ),
                      yHeight(8.h),
                      AppText(
                        text: 'You need more tokens to place this bet.',
                        textSize: 13.spMin,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey929292,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textAlign: TextAlign.center,
                      ),
                      yHeight(18.h),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.whiteFCFDFD.withValues(alpha: 0.08),
                      ),
                      yHeight(20.h),
                      AppText(
                        text: '05 Tokens',
                        textSize: 22.spMin,
                        fontWeight: FontWeight.w700,
                        color: AppColors.redFF2C32,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textAlign: TextAlign.center,
                      ),
                      yHeight(22.h),
                      CommonButton(
                        title: 'Buy Tokens',
                        height: 54.h,
                        borderRadius: 7,
                        textSize: 13.spMin,
                        onPressed: () => Get.toNamed(Routes.VOTE_BALANCE),
                      ),
                      yHeight(15.h),
                      _CancelButton(onPressed: Get.back),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CancelButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _CancelButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 49.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.whiteFCFDFD,
          side: BorderSide(
            color: AppColors.whiteFCFDFD.withValues(alpha: 0.08),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7.r),
          ),
          backgroundColor: AppColors.black0D1114,
        ),
        child: AppText(
          text: 'Cancel',
          textSize: 13.spMin,
          fontWeight: FontWeight.w700,
          color: AppColors.whiteFCFDFD,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ),
    );
  }
}

class _TokenWalletIcon extends StatelessWidget {
  const _TokenWalletIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 75.w,
      height: 57.h,
      child: CustomPaint(painter: _TokenWalletPainter()),
    );
  }
}

class _TokenWalletPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()..color = const Color(0xFF38E13E);
    final foldPaint = Paint()..color = const Color(0xFF32D737);
    final dotPaint = Paint()..color = AppColors.backgroundColor;

    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.12,
        size.height * 0.22,
        size.width * 0.76,
        size.height * 0.72,
      ),
      Radius.circular(size.width * 0.06),
    );

    final fold = Path()
      ..moveTo(size.width * 0.18, size.height * 0.23)
      ..lineTo(size.width * 0.72, size.height * 0.02)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.01,
        size.width * 0.78,
        size.height * 0.08,
      )
      ..lineTo(size.width * 0.78, size.height * 0.25)
      ..close();

    canvas.drawPath(fold, foldPaint);
    canvas.drawRRect(body, bodyPaint);
    canvas.drawCircle(
      Offset(size.width * 0.74, size.height * 0.58),
      size.width * 0.04,
      dotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
