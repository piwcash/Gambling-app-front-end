import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/common_widget/player_back_icon.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class GovermentDocumentView extends StatelessWidget {
  const GovermentDocumentView({
    super.key,
    this.onDocumentTap,
    this.onUploadTap,
    this.onContinue,
  });

  final VoidCallback? onDocumentTap;
  final VoidCallback? onUploadTap;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 20.h),
          child: Column(
            children: [
              Row(
                children: [
                  const BackIconButton(),
                  Expanded(
                    child: AppText(
                      text: 'Upload Government Document',
                      textSize: 21.spMin,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              yHeight(32.h),
              Expanded(
                child: ListView(
                  children: [
                    CustomTextField(
                      label: 'Choose Document',
                      hintText: 'Select document type',
                      readOnly: true,
                      onTap: onDocumentTap,
                      prefixIcon: Icon(
                        Icons.public_outlined,
                        size: 16.spMin,
                        color: AppColors.white,
                      ),
                      suffixIcon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 22.spMin,
                        color: AppColors.grey929292,
                      ),
                    ),
                    yHeight(14.h),
                    AppAssets.imagesUploadDocument.png(),
                    yHeight(24.h),
                  ],
                ),
              ),
              yHeight(20.h),
              CommonButton(
                title: 'Continue',
                onPressed: onContinue,
                borderRadius: 10,
                textSize: 14.spMin,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
