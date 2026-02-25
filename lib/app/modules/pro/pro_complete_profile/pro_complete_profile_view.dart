import 'dart:io';

import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/profile_image_picker.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_complete_profile_controller.dart';

class ProCompleteProfileView extends GetView<ProCompleteProfileController> {
  const ProCompleteProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProCompleteProfileController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.accountInfo,
        currentStep: 1,
        subtitle: AppStrings.letsStartWithYourBasicInfo,
        title: AppStrings.completeYourProfile,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.completeYourProfileKey,
            child: Column(
              children: [
                Obx(() {
                  return ProfileImagePicker(
                    image: controller.profileImage.value.isNotEmpty
                        ? FileImage(File(controller.profileImage.value))
                        : null,
                    onTap: () => controller.cameraHelper.openImagePicker(
                      fileType: 'profile',
                    ),
                  );
                }),
                //FULL NAME
                CustomTitleTextfieldWidget(
                  controller: controller.fullNameTextController,
                  title: AppStrings.fullName,
                  hintText: AppStrings.enterFullName,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Full name is required";
                    }
                    return null;
                  },
                ),

                //PHONE NUMBER
                CustomTitleTextfieldWidget(
                  controller: controller.phoneTextController,
                  title: AppStrings.phoneNumber,
                  hintText: AppStrings.enterPhoneNumber,
                  maxLength: 10,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Phone number is required";
                    }
                    final phone = value.trim();
                    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
                      return "Enter a valid 10-digit phone number";
                    }
                    return null;
                  },
                ),

                //EXPERIENCE
                CustomTitleTextfieldWidget(
                  controller: controller.experienceTextController,
                  title: AppStrings.experience,
                  hintText: AppStrings.enterExperience,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Experience is required";
                    }
                    return null;
                  },
                ),

                //DESCRIPTION
                CustomTitleTextfieldWidget(
                  controller: controller.descriptionTextController,
                  title: AppStrings.aboutDescription,
                  hintText: AppStrings.tellUsAboutYourself,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Description is required";
                    }
                    return null;
                  },
                ),

                CustomButton(
                  title: AppStrings.nextStep,
                  onTap: () {
                    if (controller.updateProfileValid()) {
                      controller.completeProfileCall();
                    }
                    // Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
