import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerTaskLocationView extends StatelessWidget {
  const CustomerTaskLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.cleaning),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: AppStrings.taskLocation,
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
          ),
          yHeight(15.h),

          // street address
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.streetAddress,
            hintText: "",
          ),

          // Optional unit or apt
          CustomTitleTextfieldWidget(
            controller: TextEditingController(),
            title: AppStrings.optionalUnit,
            hintText: "",
          ),
        ],
      ).paddingSymmetric(horizontal: 18, vertical: 20),
      bottomNavigationBar: CustomButton(
        backGroundColor: AppColors.yellowFDC700,
        borderRadius: 12,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        textFontWeight: FontWeight.w500,
        textSize: 16.spMin,
        title: AppStrings.continues,
        onTap: () => Get.toNamed(Routes.CUSTOMER_ROOM_CLEAN_TASK),
      ).paddingSymmetric(horizontal: 18, vertical: 30),
    );
  }
}
