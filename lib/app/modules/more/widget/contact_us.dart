import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common/util/validators.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';

class ContactUs extends GetView<MoreController> {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: GetBuilder<MoreController>(
        initState: (_) => controller.onContactUsOpened(),
        builder: (_) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(15.w, 55.h, 15.w, 25.h),
            child: Form(
              key: controller.contactUsFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CommonHeader(title: 'Contact Us'),
                  yHeight(30.h),
                  const _ContactInfoTile(
                    icon: Icons.mail_outline,
                    iconBackgroundColor: Color(0xFF148800),
                    label: 'Email',
                    value: 'support@fanvote.com',
                  ),
                  yHeight(15.h),
                  const _ContactInfoTile(
                    icon: Icons.phone_outlined,
                    iconBackgroundColor: Color(0xFF2E56AE),
                    label: 'Phone',
                    value: '+1 (555) 123-4567',
                  ),
                  yHeight(15.h),
                  const _ContactInfoTile(
                    icon: Icons.location_on_outlined,
                    iconBackgroundColor: Color(0xFFE53658),
                    label: 'Address',
                    value: '123 Football Street',
                    caption: 'Sports City, SC 12345',
                  ),
                  yHeight(20.h),
                  AppText(
                    text: 'Send Us a Message',
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  yHeight(10.h),
                  CustomTextField(
                    controller: controller.contactUsFullname,
                    label: 'Name',
                    hintText: 'Your name',
                    textInputAction: TextInputAction.done,
                    prefixIcon: AppAssets.iconsFullName.svg(),
                    validator: Validators.validateEmpty,
                    readOnly: true,
                  ),
                  yHeight(12.h),
                  CustomTextField(
                    controller: controller.contactUsEmail,
                    label: 'Email',
                    hintText: 'your.email@example.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    prefixIcon: AppAssets.iconsEmail.svg(),
                    validator: Validators.validateEmail,
                    readOnly: true,
                  ),
                  yHeight(12.h),
                  CustomTextField(
                    controller: controller.contactUsSubject,
                    label: 'Subject',
                    hintText: 'Select a subject',
                    textInputAction: TextInputAction.next,
                    prefixIcon: AppAssets.iconsFileText.svg(
                      color: AppColors.white,
                    ),
                    validator: Validators.validateEmpty,
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.grey929292,
                      size: 20.spMin,
                    ),
                  ),
                  yHeight(12.h),
                  _MessageField(controller: controller.contactUsMessage),
                  yHeight(15.h),
                  CommonButton(
                    title: 'Send Message',
                    onPressed: () {
                      if (controller.contactUsFormKey.currentState
                              ?.validate() ??
                          false) {
                        controller.contactUsCall();
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContactInfoTile extends StatelessWidget {
  final IconData icon;
  final Color iconBackgroundColor;
  final String label;
  final String value;
  final String? caption;

  const _ContactInfoTile({
    required this.icon,
    required this.iconBackgroundColor,
    required this.label,
    required this.value,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Icon(icon, color: AppColors.whiteFCFDFD, size: 20.spMin),
          ),
          xWidth(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: label,
                  textSize: 14.spMin,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                yHeight(2.h),
                AppText(
                  text: value,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                if (caption != null) ...[
                  yHeight(2.h),
                  AppText(
                    text: caption!,
                    textSize: 14.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageField extends StatelessWidget {
  final TextEditingController controller;

  const _MessageField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAssets.iconsMgs.svg(width: 18.w),
              xWidth(8.w),
              AppText(
                text: 'Message',
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w600,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
            ],
          ),
          yHeight(8.h),
          Expanded(
            child: TextFormField(
              maxLines: null,
              expands: true,
              keyboardType: TextInputType.multiline,
              textAlignVertical: TextAlignVertical.top,
              validator: Validators.validateEmpty,
              cursorColor: AppColors.white,
              style: TextStyle(
                color: AppColors.white,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w500,
              ),
              controller: controller,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Tell us how we can help you...',
                hintStyle: TextStyle(
                  color: AppColors.grey929292,
                  fontSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w500,
                ),
                errorStyle: TextStyle(
                  height: 0.4,
                  color: AppColors.amaranth,
                  fontSize: 13.spMin,
                  fontFamily: AppStrings.fontFamilyManrope,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
