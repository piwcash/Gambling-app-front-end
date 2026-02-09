import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:get/get.dart';

class CustomerDescribeSpaceView extends GetView<CustomerHomeController> {
  const CustomerDescribeSpaceView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerHomeController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.describeYourTask),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: AppStrings.describeSpace,
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
          ),
          yHeight(15.h),
          AppText(
            text: AppStrings.judgementHere,
            textSize: 16.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),
          yHeight(20.h),
          // bathroom listing
          ListView.builder(
            shrinkWrap: true,
            itemCount: controller.describesSpaceList.length,
            itemBuilder: (context, index) => Container(
              width: context.width,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyE5E7EB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: AppText(
                  text: controller.describesSpaceList[index],
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                  lineHeight: 0,
                ),
              ),
            ).paddingOnly(bottom: 12),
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
        onTap: () => Get.toNamed(Routes.CUSTOMER_PET_LIVE),
      ).paddingSymmetric(horizontal: 18, vertical: 30),
    );
  }
}
