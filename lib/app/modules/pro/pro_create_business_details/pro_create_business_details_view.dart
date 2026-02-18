import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_create_business_details_controller.dart';

class ProCreateBusinessDetailsView
    extends GetView<ProCreateBusinessDetailsController> {
  const ProCreateBusinessDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProCreateBusinessDetailsController());
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.businessDetails,
        currentStep: 2,
        subtitle: AppStrings.tellUsAboutYourBusiness,
        title: AppStrings.businessInformation,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.createBusinessKey,
            child: Column(
              children: [
                // 10.verticalSpace,
                //Business NAME
                CustomTitleTextfieldWidget(
                  controller: controller.businessNameController,
                  title: AppStrings.businessName,
                  hintText: AppStrings.enterv,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Business name is required";
                    }
                    return null;
                  },
                ),

                //ROLE
                CustomTitleTextfieldWidget(
                  controller: controller.roleController,
                  title: AppStrings.role,
                  hintText: AppStrings.enterRole,
                  suffixIcon: AppAssets.iconsArrowDown.svg(),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Role is required";
                    }
                    return null;
                  },
                ),

                //CATEGORY
                CustomTitleTextfieldWidget(
                  controller: controller.categoryController,
                  title: AppStrings.category,
                  hintText: AppStrings.enterCategory,
                  suffixIcon: AppAssets.iconsArrowDown.svg(),
                  readOnly: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Category is required";
                    }
                    return null;
                  },
                ),

                //SUB CATEGORY
                CustomTitleTextfieldWidget(
                  controller: controller.subCategoryController,
                  title: AppStrings.subCategory,
                  hintText: AppStrings.enterSubCategory,
                  suffixIcon: AppAssets.iconsArrowDown.svg(),
                  readOnly: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Sub category is required";
                    }
                    return null;
                  },
                ),

                //SERVICE AREA
                CustomTitleTextfieldWidget(
                  controller: controller.serviceAreaController,
                  title: AppStrings.serviceArea,
                  hintText: AppStrings.enterSubCategory,
                  readOnly: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Service is required";
                    }
                    return null;
                  },
                ),

                // //Business DESCRIPTION
                // CustomTitleTextfieldWidget(
                //   controller: controller.businessDescriptionController,
                //   title: AppStrings.bsunessDescription,
                //   hintText: AppStrings.describeYourServices,
                //   validator: (value) {
                //     if (value == null || value.trim().isEmpty) {
                //       return "Business Description is required";
                //     }
                //     return null;
                //   },
                // ),
                CustomButton(
                  title: AppStrings.nextStep,
                  onTap: () {
                    Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
                    // if (controller.createProfileValid()) {
                    //   controller.completeProfileCall();
                    // }
                  },
                ),
                40.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
