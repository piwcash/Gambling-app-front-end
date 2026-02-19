import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/profile_image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/title_textfield_widget.dart';
import '../pro_setting_controller.dart';

class ProEditProfilesView extends GetView<ProSettingController> {
  const ProEditProfilesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.editProfile),
      body: SingleChildScrollView(
        child: Form(
          key: controller.updateProfileKey,
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: Obx(() {
                  return ProfileImagePicker(
                    image: controller.profileImageShow,
                    onTap: () => controller.cameraHelper.openImagePicker(
                      fileType: 'profile',
                    ),
                  );
                }),
              ),

              yHeight(15.spMin),
              //FULL NAME
              CustomTitleTextfieldWidget(
                controller: controller.fullNameUp,
                title: AppStrings.fullName,
                hintText: AppStrings.enterFullName,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Full name is required";
                  }
                  return null;
                },
              ),

              //Email address
              CustomTitleTextfieldWidget(
                controller: controller.emailUp,
                title: AppStrings.email,
                readOnly: true,
                hintText: AppStrings.exampleCom,
              ),

              //Location
              CustomTitleTextfieldWidget(
                // suffixIcon: AppAssets.iconsArrowDown.svg(),
                controller: controller.firstLocationUp,
                title: AppStrings.location,
                hintText: "San Francisco",
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Location is required";
                  }
                  return null;
                },
              ),

              CustomTitleTextfieldWidget(
                hideTitle: true,
                // suffixIcon: AppAssets.iconsArrowDown.svg(),
                controller: controller.secondLocationUp,
                title: "",
                hintText: "United States",
              ),
              yHeight(20.spMin),
              CustomButton(
                backGroundColor: AppColors.yellowFDC700,
                borderRadius: 12,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textFontWeight: FontWeight.w500,
                textSize: 16.spMin,
                title: AppStrings.save,
                onTap: () {
                  if (controller.updateProfileValid()) {
                    controller.updateProfileCall();
                  }
                },
              ),
            ],
          ).paddingSymmetric(horizontal: 18, vertical: 15),
        ),
      ),
    );
  }
}
