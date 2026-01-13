import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/profile_image_picker.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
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
          child: Column(
            children: [
              ProfileImagePicker(onTap: () {}),

              //FULL NAME
              CustomTitleTextfieldWidget(
                controller: controller.fullNameTextController,
                title: AppStrings.fullName,
                hintText: AppStrings.enterFullName,
              ),

              //PHONE NUMBER
              CustomTitleTextfieldWidget(
                controller: controller.phoneTextController,
                title: AppStrings.phoneNumber,
                hintText: AppStrings.enterPhoneNumber,
              ),

              //EXPERIENCE
              CustomTitleTextfieldWidget(
                controller: controller.experienceTextController,
                title: AppStrings.experience,
                hintText: AppStrings.enterExperience,
              ),

              //DESCRIPTION
              CustomTitleTextfieldWidget(
                controller: controller.descriptionTextController,
                title: AppStrings.aboutDescription,
                hintText: AppStrings.tellUsAboutYourself,

                maxLines: 3,
              ),

              CustomButton(
                title: AppStrings.nextStep,
                onTap: () {
                  Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
                },
              ),
            ],
          ),
        ),
      ),
    )
    
    ;
  }
}
