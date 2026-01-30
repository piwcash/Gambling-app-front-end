import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../widgets/common_back_app_bar.dart';
import 'customer_new_job_controller.dart';

class CustomerNewJobView extends GetView<CustomerNewJobController> {
  const CustomerNewJobView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.postNewJob),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: AlignmentGeometry.center,
              child: AppAssets.iconsBasicInfoStrip.svg(
                width: context.width * .75,
              ),
            ).paddingSymmetric(vertical: 10),
            yHeight(15.spMin),
            AppText(
              text: AppStrings.letsStartBasic,
              textSize: 20.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
            ),
            yHeight(4.spMin),
            AppText(
              text: AppStrings.tellUsWhatjob,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.blue4A5565,
            ),
            yHeight(15.spMin),

            // Job title
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.jobTitle,
              hintText: AppStrings.enterSubject,
            ),

            // Category
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.categoryTag,
              hintText: AppStrings.enterSubject,
              suffixIcon: AppAssets.iconsArrowDown.svg(),
            ),

            // Sub Category
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.subCategoryTag,
              hintText: AppStrings.enterSubject,
              suffixIcon: AppAssets.iconsArrowDown.svg(),
            ),

            // Start Data
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.starDate,
              hintText: AppStrings.enterSubject,
            ),

            // End Data
            CustomTitleTextfieldWidget(
              controller: TextEditingController(),
              title: AppStrings.endDate,
              hintText: AppStrings.enterSubject,
            ),

            CustomButton(
              backGroundColor: AppColors.yellowFDC700,
              borderRadius: 12,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              textFontWeight: FontWeight.w500,
              textSize: 16.spMin,
              title: AppStrings.next,
              onTap: () => Get.toNamed(Routes.CUSTOMER_JOB_DETAIL),
            ),
            yHeight(15.spMin),
          ],
        ).paddingSymmetric(horizontal: 18),
      ),
    );
  }
}
