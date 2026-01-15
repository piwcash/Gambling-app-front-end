import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/modules/widgets/icon_title_widget.dart';
import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LiabilityInsuranceSectionWidget extends StatelessWidget {
  final String insuranceProvider;
  final String img;
  final String expiryDate;

  final String policyNumber;
  final String coverageAmount;

  final VoidCallback onEdit;

  const LiabilityInsuranceSectionWidget({
    super.key,
    required this.insuranceProvider,
    required this.policyNumber,
    required this.expiryDate,
    required this.coverageAmount,

    required this.onEdit,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: AppStrings.liabilityInsurance,
      onEdit: onEdit,
      child: Column(
        children: [
          licenseWidget(img: img, title: AppStrings.insuranceCertificate),
          10.verticalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconTitleWidget(
                icon: AppAssets.iconsIdCard,
                title: insuranceProvider,
              ),
              10.verticalSpace,
              IconTitleWidget(
                icon: AppAssets.iconsFileUser2,
                title: policyNumber,
              ),
              10.verticalSpace,

              IconTitleWidget(
                icon: AppAssets.iconsBadgeDollarSign,
                title: coverageAmount,
              ),
              10.verticalSpace,
              IconTitleWidget(
                icon: AppAssets.iconsCalendarDays,
                title: expiryDate,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget licenseWidget({required String img, required String title}) {
    return Container(
      width: Get.width,
      height: Get.width * .45,
      decoration: BoxDecoration(
        color: AppColors.greyF9FAFB,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: title,
              textSize: 16.spMin,
              color: AppColors.blue4A5565,
              fontWeight: FontWeight.w400,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
            5.verticalSpace,
            CustomCacheNetworkImage(
              // imageRadius: 8,
              img: img,
              width: Get.width * .5,
              height: Get.width * .3,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
