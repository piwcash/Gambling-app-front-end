import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/all_country.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: GetBuilder<MoreController>(
        initState: (_) => controller.onEditProfileOpened(),
        builder: (_) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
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
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z ]'),
                              ),
                            ],
                          ),
                          yHeight(16.h),
                          _countryDropdown(),
                          yHeight(24.h),
                        ],
                      ),
                    ),
                  ),
                  CommonButton(
                    title: "Save Changes",
                    onPressed: controller.updateProfileCall,
                  ),
                  yHeight(24.h),
                ],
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

  Widget _countryDropdown() {
    return StatefulBuilder(
      builder: (context, setState) {
        final selectedCountry =
            AllCountry.countries.contains(controller.editProfileCountry.text)
            ? controller.editProfileCountry.text
            : null;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColors.black0D1114,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  AppAssets.iconsCountry.svg(),
                  SizedBox(width: 8.w),
                  AppText(
                    text: AppStrings.country,
                    fontFamily: AppStrings.fontFamilyManrope,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              yHeight(10.h),
              LayoutBuilder(
                builder: (context, constraints) {
                  return PopupMenuButton<String>(
                    color: AppColors.black0D1114,
                    offset: Offset(0, 35.h),
                    constraints: BoxConstraints(
                      minWidth: constraints.maxWidth,
                      maxWidth: constraints.maxWidth,
                      maxHeight: 300.h,
                    ),
                    position: PopupMenuPosition.under,
                    onSelected: (value) {
                      setState(() {
                        controller.editProfileCountry.text = value;
                      });
                    },
                    itemBuilder: (context) => AllCountry.countries
                        .map(
                          (country) => PopupMenuItem<String>(
                            value: country,
                            child: Text(
                              country,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16.spMin,
                                fontFamily: AppStrings.fontFamilyManrope,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            selectedCountry ?? AppStrings.selectCountry,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: selectedCountry == null
                                  ? AppColors.grey929292
                                  : AppColors.white,
                              fontSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyManrope,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.white,
                          size: 24.w,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
