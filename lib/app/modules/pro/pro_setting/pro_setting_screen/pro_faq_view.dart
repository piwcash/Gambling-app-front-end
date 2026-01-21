import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';

class ProFaqView extends StatelessWidget {
  const ProFaqView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.frequentlyAskQuestion),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppText(
              text: AppStrings.fAQTitle,
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.darkGrey515D6C,
            ),
            yHeight(20.spMin),
            // Plateform about
            CommonMaterialCard(
              radius: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: SectionTitleText(
                          text: AppStrings.plateformAbout,
                        ),
                      ),
                      AppAssets.iconsMinus.svg(),
                    ],
                  ),
                  yHeight(15.spMin),
                  SectionTitleText(
                    text: AppStrings.plateformDescription,
                    size: 15,
                    color: AppColors.grey36454C,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(
                    child: SectionTitleText(text: AppStrings.homeownerpost),
                  ),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(
                    child: SectionTitleText(text: AppStrings.contractorMatch),
                  ),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(
                    child: SectionTitleText(text: AppStrings.chatContract),
                  ),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(
                    child: SectionTitleText(text: AppStrings.paymentSupport),
                  ),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(
                    child: SectionTitleText(text: AppStrings.contractorReceive),
                  ),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
            yHeight(20.spMin),
            // Home owner post job
            CommonMaterialCard(
              radius: 12,
              child: Row(
                children: [
                  Expanded(child: SectionTitleText(text: AppStrings.postJob)),
                  AppAssets.iconsPlused.svg(),
                ],
              ),
            ),
          ],
        ).paddingAll(18),
      ),
    );
  }
}

class SectionTitleText extends StatelessWidget {
  final String? text;
  final Color? color;
  final double? size;
  final FontWeight? fontWeight;

  const SectionTitleText({
    super.key,
    this.size,
    this.fontWeight,
    this.color,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    return AppText(
      text: text!,
      textSize: size ?? 17.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color ?? AppColors.black,
      textAlign: TextAlign.start,
    );
  }
}
