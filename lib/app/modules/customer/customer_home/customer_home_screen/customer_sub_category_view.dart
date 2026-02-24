import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/common_back_app_bar.dart';

class CustomerSubCategoryView extends GetView<CustomerHomeController> {
  const CustomerSubCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.subCategory),
      body: ListView.builder(
        itemCount: controller.subcategoryModel!.data!.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var data = controller.subcategoryModel!.data![index];
          return CommonMaterialCard(
            elevation: 0,
            radius: 10,
            color: AppColors.blue2782A0.withValues(alpha: .1),
            child: AppText(
              text: data.subcategoryName!,
              textSize: 16.spMin,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
          ).paddingSymmetric(vertical: 8);
        },
      ).paddingSymmetric(horizontal: 18),
    );
  }
}
