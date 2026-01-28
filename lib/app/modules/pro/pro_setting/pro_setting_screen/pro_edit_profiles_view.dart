import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/profile_image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import '../../../../common/util/extensions.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/title_textfield_widget.dart';

class ProEditProfilesView extends StatelessWidget {
  const ProEditProfilesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.editProfile),
      body: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.center,
            child: ProfileImagePicker(onTap: () {}),
          ),
          yHeight(15.spMin),
          //FULL NAME
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.fullName,
            hintText: AppStrings.enterFullName,
          ),

          //Email address
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.email,
            hintText: AppStrings.exampleCom,
          ),

          //Location
          CustomTitleTextfieldWidget(
            suffixIcon: AppAssets.iconsArrowDown.svg(),
            controller: TextEditingController(),
            title: AppStrings.location,
            hintText: "San Francisco",
          ),

          CustomTitleTextfieldWidget(
            hideTitle: true,
            suffixIcon: AppAssets.iconsArrowDown.svg(),
            controller: TextEditingController(),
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
          ),
        ],
      ).paddingSymmetric(horizontal: 18, vertical: 15),
    );
  }
}
