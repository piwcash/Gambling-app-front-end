import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/common_back_app_bar.dart';

class ProProfileManagement extends GetView<ProSettingController> {
  const ProProfileManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.profileManagement),
      body: GetBuilder<ProSettingController>(
        builder: (controller) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User data card
              Stack(
                children: [
                  CommonMaterialCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CustomCacheNetworkImage(
                              img:
                                  "${Constants.profilePhotoPathUrl}/${controller.profileModel?.data?.photo ?? ""}",
                              shape: ImageShape.circle,
                              size: 75.w,
                            ),
                            xWidth(17.spMin),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // user name
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    textTitle(
                                      title:
                                          controller
                                              .profileModel
                                              ?.data
                                              ?.fullName ??
                                          "",
                                      size: 24,
                                      color: AppColors.black0A0A0A,
                                    ),
                                    xWidth(5.spMin),
                                    AppAssets.iconsVerify.svg(),
                                  ],
                                ),
                                yHeight(3.spMin),
                                textTitle(
                                  title:
                                      controller
                                          .profileModel
                                          ?.data
                                          ?.businessName ??
                                      "Not update",
                                  fontWeight: FontWeight.w400,
                                ),
                                yHeight(4.spMin),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    AppAssets.iconsLocationMag.svg(),
                                    xWidth(4.spMin),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: textTitle(
                                        title:
                                            controller
                                                .profileModel
                                                ?.data
                                                ?.location ??
                                            "Not update",
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                yHeight(3.spMin),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    AppAssets.iconsBriefcaseGrey.svg(),
                                    xWidth(4.spMin),
                                    Padding(
                                      padding: EdgeInsets.only(top: 5),
                                      child: textTitle(
                                        title:
                                            'Experience:  ${controller.profileModel?.data?.experience}',
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        AppAssets.iconsLine.svg().paddingSymmetric(
                          vertical: 20,
                        ),
                        Row(
                          children: [
                            cardContain(title: AppStrings.plumbing),
                            xWidth(10.spMin),
                            cardContain(title: AppStrings.electrical),
                            xWidth(10.spMin),
                            cardContain(title: AppStrings.carpentry),
                            xWidth(10.spMin),
                            cardContain(title: AppStrings.painting),
                          ],
                        ),
                        yHeight(23.spMin),
                        textTitle(
                          size: 14.5,
                          fontWeight: FontWeight.w400,
                          title:
                              controller.profileModel?.data?.bio ??
                              "Not update",
                        ),
                        yHeight(15.spMin),
                        CustomButton(
                          height: 43,
                          backGroundColor: AppColors.yellowFDC700,
                          borderRadius: 12,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          textFontWeight: FontWeight.w500,
                          textSize: 16.spMin,
                          title: AppStrings.editProfile,
                          onTap: () => Get.toNamed(Routes.PRO_EDIT_PROFILE),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 15,
                    top: 10,
                    child: AppAssets.iconsSubCap.svg(),
                  ),
                ],
              ).paddingSymmetric(horizontal: 18),
              yHeight(15.spMin),
              // Earning overview
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(1),
                  child: Row(
                    children: [
                      xWidth(18.spMin),
                      overViewCard(
                        topIcon: AppAssets.iconsBgBriefcase.svg(),
                        primaryValue: "47",
                        primaryLabel: "Total Bids Made",
                        primaryValueColor: AppColors.blue101828,
                        bottomIcon: AppAssets.iconsWinRate.svg(),
                        bottomText: "49% win rate",
                      ),
                      xWidth(10.spMin),
                      overViewCard(
                        topIcon: AppAssets.iconsBgJobWin.svg(),
                        primaryValue: "23",
                        primaryLabel: "Jobs Won",
                        primaryValueColor: AppColors.blue101828,
                        bottomIcon: AppAssets.iconsWinRate.svg(),
                        bottomText: "21 completed",
                        showBar: false,
                      ),
                      xWidth(10.spMin),
                      overViewCard(
                        showStar: true,
                        topIcon: AppAssets.iconsBgBriefcase.svg(),
                        primaryValue: "\$12,450",
                        primaryLabel: "Total Earnings",
                        primaryValueColor: AppColors.blue101828,
                        bottomIcon: AppAssets.iconsWinRate.svg(),
                        bottomText: " 4.5 average rating",
                        showBar: false,
                      ),
                    ],
                  ),
                ),
              ),

              yHeight(15.spMin),
              CommonMaterialCard(
                child: AppAssets.iconsEarningOverview.svg(),
              ).paddingSymmetric(horizontal: 18),
              yHeight(15.spMin),

              // Recent jobs
              CommonMaterialCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        textTitle(
                          title: AppStrings.availableJob,
                          size: 20.spMin,
                          color: AppColors.black,
                        ),
                        AppText(
                          text: AppStrings.viewAll,
                          textSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.yellowA65F00,
                          underline: true,
                          underlineColor: AppColors.yellowA65F00,
                        ),
                      ],
                    ),
                    yHeight(15.spMin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        textTitle(
                          title: "Interior House Painting",
                          size: 14.spMin,
                          color: AppColors.black,
                        ),
                        textTitle(
                          title: "\$1,450",
                          size: 14.spMin,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                    yHeight(5.spMin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        status(
                          title: "Completed",
                          color: AppColors.darkGreen008236,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            AppAssets.iconsStar.svg(width: 18),
                            textTitle(
                              title: "4.5",
                              size: 14.spMin,
                              color: AppColors.black,
                            ),
                          ],
                        ),
                      ],
                    ),
                    yHeight(20.spMin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        textTitle(
                          title: "Kitchen Sink Repair",
                          size: 14.spMin,
                          color: AppColors.black,
                        ),
                        textTitle(
                          title: "\$1,450",
                          size: 14.spMin,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                    yHeight(5.spMin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        status(
                          title: "in-progress",
                          color: AppColors.blue1447E6,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            AppAssets.iconsStar.svg(width: 18),
                            textTitle(
                              title: "4.5",
                              size: 14.spMin,
                              color: AppColors.black,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ).paddingSymmetric(horizontal: 18),

              //  Portfolio
              yHeight(25.spMin),
              textTitle(
                title: AppStrings.portffolio,
                size: 20,
                color: AppColors.black,
              ).paddingSymmetric(horizontal: 18),
              yHeight(10.spMin),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1,
                ),
                itemCount:
                    (controller.profileModel?.data?.portfolio?.length ?? 0) + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return GestureDetector(
                      onTap: () => controller.cameraHelper.openImagePicker(
                        fileType: 'portfolio',
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: DottedBorder(
                          options: RectDottedBorderOptions(
                            dashPattern: const [8, 10],
                            strokeWidth: 2,
                            color: AppColors.greyD1D5DC,
                          ),
                          child: Center(child: AppAssets.iconsUploadImg.svg()),
                        ),
                      ),
                    );
                  } else {
                    final data =
                        controller.profileModel?.data?.portfolio?[index - 1];
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomCacheNetworkImage(
                          borderRadius: 12,
                          img:
                              '${Constants.profileDocumentPathUrl}/${data?.file ?? ""}',
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: GestureDetector(child: AppAssets.iconsX.svg()),
                        ),
                      ],
                    );
                  }
                },
              ).paddingSymmetric(horizontal: 18),
            ],
          ),
        ),
      ),
    );
  }
}

AppText textTitle({
  String? title,
  double? size,
  String? fontFamily,
  FontWeight? fontWeight,
  dynamic color,
}) {
  return AppText(
    text: title!,
    textSize: size ?? 16.spMin,
    fontFamily: fontFamily ?? AppStrings.fontFamilyRocGrotesk,
    fontWeight: fontWeight ?? FontWeight.w500,
    color: color ?? AppColors.darkGrey515D6C,
  );
}

Container cardContain({String? title}) {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.greyF2EDEE,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: AppText(
          text: title!,
          textSize: 12.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
        ),
      ),
    ),
  );
}

Widget overViewCard({
  Widget? topIcon,
  String? primaryValue,
  String? primaryLabel,
  Widget? bottomIcon,
  String? bottomText,
  Color? primaryValueColor,
  bool? showBar,
  bool? showStar,
}) {
  return SizedBox(
    width: Get.width * .77,
    child: CommonMaterialCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              topIcon!,
              xWidth(10.spMin),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textTitle(
                    title: primaryValue,
                    size: 24,
                    color: primaryValueColor,
                  ),
                  textTitle(title: primaryLabel, fontWeight: FontWeight.w400),
                ],
              ),
            ],
          ),
          yHeight(10.spMin),
          if (showBar == false) ...{
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                (showStar == true)
                    ? AppAssets.iconsStar.svg(width: 18)
                    : SizedBox(),
                textTitle(title: bottomText, size: 14),
              ],
            ),
          } else ...{
            Row(
              children: [
                bottomIcon!,
                xWidth(10.spMin),
                textTitle(title: bottomText, size: 14),
              ],
            ),
          },
        ],
      ),
    ),
  );
}

///  Category Badge
Widget status({String? title, Color? color}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: color!.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: title!,
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: color,
    ),
  );
}
