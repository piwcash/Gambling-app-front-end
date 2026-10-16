import 'dart:io';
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
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/auth/agent_profile/agent_profile_controller.dart';

class AgentProfileView extends GetView<AgentProfileController> {
  const AgentProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      yHeight(15.h),
                      CommonHeader(title: AppStrings.createProfile),
                      yHeight(30.h),
                      Center(
                        child: GetBuilder<AgentProfileController>(
                          builder: (_) => profileImagePicker(),
                        ),
                      ),
                      yHeight(35.h),
                      CustomTextField(
                        controller: controller.firstNameController,
                        label: 'First Name',
                        hintText: 'Enter First name',
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsFullName.svg(),
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                        ],
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.lastNameController,
                        label: 'Last Name',
                        hintText: 'Enter Last name',
                        textInputAction: TextInputAction.next,
                        prefixIcon: AppAssets.iconsFullName.svg(),
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                        ],
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.dateOfBirthController,
                        label: 'Date of Birth(DOB)',
                        hintText: 'MM/DD/YYYY',
                        readOnly: true,
                        onTap: () => _pickDateOfBirth(context),
                        prefixIcon: AppAssets.iconsEmail.svg(),
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.agentEmail,
                        label: AppStrings.emailAddress,
                        hintText: AppStrings.emailHint,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsEmail.svg(),
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.ssnController,
                        label: 'SSN (USA)',
                        hintText: '123-456-789',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsCountry.svg(),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(9),
                        ],
                      ),
                      yHeight(20.h),
                      CommonButton(
                        title: 'Continue',
                        onPressed: controller.submitProfile,
                      ),
                      yHeight(24.h),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget profileImagePicker() {
    final selectedImage = controller.uploadImag;

    return GestureDetector(
      onTap: () =>
          controller.cameraHelper.openImagePicker(fileType: 'create_profile'),
      child: selectedImage == null
          ? AppAssets.iconsProfileUpload.svg(width: 105.w)
          : ClipOval(
              child: Image.file(
                File(selectedImage),
                width: 104.w,
                height: 104.w,
                fit: BoxFit.cover,
              ),
            ),
    );
  }

  Future<void> _pickDateOfBirth(BuildContext context) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate:
          controller.dateOfBirth ?? DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.amaranth,
            onPrimary: AppColors.white,
            surface: AppColors.black,
            onSurface: AppColors.white,
          ),
          datePickerTheme: const DatePickerThemeData(
            backgroundColor: AppColors.black,
            surfaceTintColor: Colors.transparent,
          ),
        ),
        child: child!,
      ),
    );
    if (date == null) return;
    controller.dateOfBirth = date;
    controller.dateOfBirthController.text =
        '${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}';
  }
}
