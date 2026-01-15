import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ResendOtpText extends StatelessWidget {
  final VoidCallback onTap;

  const ResendOtpText({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: AppStrings.didntReceiveOtp,
        style: TextStyle(
          fontSize: 15.spMin,
          color: AppColors.blue1E2939,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyUrbanist,
        ),

        children: [
          TextSpan(
            text: AppStrings.resendOtp,
            style: TextStyle(
              fontSize: 15.spMin,
              fontWeight: FontWeight.w700,
              fontFamily: AppStrings.fontFamilyUrbanist,
              color: AppColors.yellowA65F00,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}
