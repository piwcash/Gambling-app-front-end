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
import 'create_profile_controller.dart';

class CreateProfileView extends GetView<CreateProfileController> {
  const CreateProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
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
                        child: GetBuilder<CreateProfileController>(
                          builder: (_) => profileImagePicker(),
                        ),
                      ),
                      yHeight(35.h),
                      CustomTextField(
                        controller: controller.fullNameController,
                        label: AppStrings.fullName,
                        hintText: AppStrings.enterFullName,
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsFullName.svg(),
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                        ],
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.countryController,
                        label: AppStrings.country,
                        hintText: AppStrings.selectCountry,
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsCountry.svg(),
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(
                            RegExp(r'[0-9@#$%^&*()_]'),
                          ),
                        ],
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.emailController,
                        label: AppStrings.emailAddress,
                        hintText: AppStrings.emailHint,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        prefixIcon: AppAssets.iconsEmail.svg(),
                      ),
                      yHeight(80.h),
                      CommonButton(
                        title: AppStrings.createProfile,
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
}
