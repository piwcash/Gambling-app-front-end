import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

import 'payment_method_controller.dart';

class AddNewCardView extends GetView<PaymentMethodController> {
  const AddNewCardView({super.key});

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
              const CommonHeader(title: 'Add New Card'),
              yHeight(24.h),
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: controller.cardNumberController,
                        label: 'Card Number',
                        hintText: 'Enter card number',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(
                          asset: AppAssets.iconsCreditCard,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                        ],
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.cardholderNameController,
                        label: 'Cardholder Name',
                        hintText: 'Enter cardholder name',
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(asset: AppAssets.iconsFullName),
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.expiryDateController,
                        label: 'Expiry date',
                        hintText: 'MM/YY',
                        keyboardType: TextInputType.datetime,
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(asset: AppAssets.iconsCalendar),
                        inputFormatters: [_ExpiryDateInputFormatter()],
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.cvvController,
                        label: 'CVV',
                        hintText: 'Enter CVV',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        prefixIcon: _FieldIcon(
                          asset: AppAssets.iconsShieldCheck,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              CommonButton(title: 'Add Card', onPressed: controller.addCard),
              yHeight(33.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limitedDigits = digits.length > 4 ? digits.substring(0, 4) : digits;
    final buffer = StringBuffer();

    for (var i = 0; i < limitedDigits.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(limitedDigits[i]);
    }

    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _FieldIcon extends StatelessWidget {
  final String asset;

  const _FieldIcon({required this.asset});

  @override
  Widget build(BuildContext context) {
    return asset.svg(width: 14.w, height: 14.w, color: AppColors.whiteFCFDFD);
  }
}
