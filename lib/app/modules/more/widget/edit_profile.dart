import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';

class EditProfile extends GetView<MoreController> {
  const EditProfile({super.key});

  static final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: GetBuilder<MoreController>(
        initState: (_) => controller.onEditProfileOpened(),
        builder: (_) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            yHeight(15.h),
                            CommonHeader(title: "Edit profile"),
                            yHeight(30.h),
                            Center(child: profileImagePicker()),
                            yHeight(35.h),
                            CustomTextField(
                              controller: controller.editProfileName,
                              label: AppStrings.fullName,
                              hintText: AppStrings.enterFullName,
                              textInputAction: TextInputAction.done,
                              prefixIcon: AppAssets.iconsFullName.svg(),
                              validator: (value) {
                                if ((value ?? '').trim().isEmpty) {
                                  return AppStrings.fieldCantBeEmpty;
                                }
                                return null;
                              },
                            ),
                            yHeight(16.h),
                            CustomTextField(
                              controller: controller.editProfileCountry,
                              label: AppStrings.country,
                              hintText: AppStrings.selectCountry,
                              textInputAction: TextInputAction.done,
                              prefixIcon: AppAssets.iconsCountry.svg(),
                              validator: (value) {
                                if ((value ?? '').trim().isEmpty) {
                                  return AppStrings.fieldCantBeEmpty;
                                }
                                return null;
                              },
                            ),
                            yHeight(24.h),
                          ],
                        ),
                      ),
                    ),
                    CommonButton(
                      title: "Save Changes",
                      onPressed: () {
                        if (!(_formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        controller.updateProfileCall();
                      },
                    ),
                    yHeight(24.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget profileImagePicker() {
    final selectedImage = controller.uploadImag;
    final profilePhoto = controller.profileModel?.data?.profilePhoto ?? '';

    return Column(
      children: [
        GestureDetector(
          onTap: () => controller.cameraHelper.openImagePicker(
            fileType: 'create_profile',
          ),
          child: selectedImage == null
              ? Stack(
                  children: [
                    _profileImage(profilePhoto),
                    Positioned(
                      bottom: 3,
                      right: 3,
                      child: AppAssets.iconsUploadFile.svg(width: 30.w),
                    ),
                  ],
                )
              : ClipOval(
                  child: Image.file(
                    File(selectedImage),
                    width: 104.w,
                    height: 104.w,
                    fit: BoxFit.cover,
                  ),
                ),
        ),
        yHeight(10.h),
        AppText(
          text: "Tab to change photo",
          color: AppColors.grey929292,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    );
  }

  Widget _profileImage(String profilePhoto) {
    if (profilePhoto.trim().isEmpty) {
      return AppAssets.iconsProfileUpload.svg(width: 105.w);
    }

    return CustomCacheNetworkImage(
      img: "${Constants.profilePhotoPathUrl}$profilePhoto",
      width: 100.w,
      height: 100.w,
      shape: ImageShape.circle,
      fit: BoxFit.cover,
      errorWidget: AppAssets.iconsProfileUpload.svg(width: 105.w),
    );
  }
}
