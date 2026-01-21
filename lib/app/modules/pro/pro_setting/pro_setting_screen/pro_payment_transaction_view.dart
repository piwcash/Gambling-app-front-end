import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/common_card_scrollable.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_cache_network_image_widget.dart';
import '../../../widgets/custom_text_field.dart';

class ProPaymentTransactionView extends StatelessWidget {
  const ProPaymentTransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.paymentAndTracking),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleText(text: AppStrings.monitorYourStatus).paddingAll(18),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.all(1),
                child: Row(
                  children: [
                    CommonCardScrollable(
                      width: context.width * .7,
                      icon: AppAssets.iconsPaymentTime.svg(),
                      title: "In Escrow",
                      amount: "\$1,800",
                      subtitle: "Pending release",
                    ),
                    xWidth(15.spMin),
                    CommonCardScrollable(
                      width: context.width * .8,
                      icon: AppAssets.iconsPaymentDollar.svg(),
                      title: "Release",
                      amount: "\$7,800",
                      subtitle: "Available for withdrawal",
                    ),
                    xWidth(15.spMin),
                    CommonCardScrollable(
                      width: context.width * .7,
                      icon: AppAssets.iconsPaymentTime.svg(),
                      title: "In Escrow",
                      amount: "\$1,800",
                      subtitle: "Pending release",
                    ),
                  ],
                ).paddingOnly(left: 18),
              ),
            ),
            //  Export CSV && PDF
            yHeight(12.spMin),
            Row(
              children: [
                Expanded(child: AppAssets.iconsExportCsv.svg()),
                xWidth(10.spMin),
                Expanded(child: AppAssets.iconsExportPdf.svg()),
              ],
            ).paddingSymmetric(horizontal: 18),

            // Payment history
            yHeight(35.spMin),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitleText(
                  text: AppStrings.paymentHistory,
                  size: 18.spMin,
                ),
                yHeight(10.spMin),
                CustomTextFieldWidget(
                  hintText: AppStrings.whatDoYouNeedHelp,
                  prefixIcon: AppAssets.iconsMagnifyingGlass.svg(),
                  padding: EdgeInsets.zero,
                  borderRadius: BorderRadius.circular(50.r),
                ),
                yHeight(20.spMin),
                // History listing
                CommonMaterialCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppAssets.iconsFileText.svg(),
                          xWidth(7.spMin),
                          SectionTitleText(
                            text: "Bathroom Remodel",
                            size: 18.spMin,
                          ),
                          Spacer(),
                          status(),
                        ],
                      ),
                      yHeight(10.spMin),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: context.width * 0.08),
                          SizedBox(
                            height: 10,
                            child: Icon(
                              Icons.circle,
                              size: 5,
                              color: AppColors.grey6A7282,
                            ),
                          ),
                          xWidth(5.spMin),
                          SectionTitleText(
                            text: "Amount:",
                            size: 14.spMin,
                            color: AppColors.grey6A7282,
                          ),
                          xWidth(5.spMin),
                          SectionTitleText(text: "\$876", size: 14.spMin),
                        ],
                      ),
                      AppAssets.iconsLine.svg().paddingSymmetric(vertical: 15),
                      // User data
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomCacheNetworkImage(
                            img: AppStrings.userNetworkImg,
                            shape: ImageShape.circle,
                            size: 50.w,
                          ),
                          xWidth(10.spMin),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: userTextSpan(
                                    userName: "Sarah Johnson",
                                    services: ' (Customer)',
                                  ),
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppAssets.iconsStar.svg(width: 15),
                                  RichText(
                                    text: TextSpan(
                                      children: userTextSpan(
                                        titleTextSize: 14.spMin,
                                        userName: "4.6",
                                        services: ' (89 reviews)',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      yHeight(20.spMin),
                      Row(
                        children: [
                          Row(
                            children: [
                              AppAssets.iconsCalender2.svg(),
                              xWidth(20.spMin),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SectionTitleText(
                                    text: "Payment Date",
                                    size: 10.spMin,
                                    color: AppColors.darkGrey515D6C,
                                  ),
                                  yHeight(5.spMin),
                                  SectionTitleText(
                                    text: "2025-02-10",
                                    size: 14.spMin,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          xWidth(35.spMin),
                          Row(
                            children: [
                              AppAssets.iconsCalender2.svg(),
                              xWidth(20.spMin),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SectionTitleText(
                                    text: "Release Date",
                                    size: 10.spMin,
                                    color: AppColors.darkGrey515D6C,
                                  ),
                                  yHeight(5.spMin),
                                  SectionTitleText(
                                    text: "2025-02-23",
                                    size: 14.spMin,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      yHeight(20.spMin),
                      AppAssets.iconsDownloadPdf.svg(),
                    ],
                  ),
                ),

                AppAssets.iconsPaymentWork.svg(),
              ],
            ).paddingSymmetric(horizontal: 18),
          ],
        ),
      ),
    );
  }
}

class SectionTitleText extends StatelessWidget {
  final String? text;
  final Color? color;
  final double? size;

  const SectionTitleText({super.key, this.size, this.color, this.text});

  @override
  Widget build(BuildContext context) {
    return AppText(
      text: text!,
      textSize: size ?? 16.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.black,
    );
  }
}

Widget status() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      color: AppColors.blue1447E6.withValues(alpha: .05),
      border: Border.all(color: AppColors.blue1447E6.withValues(alpha: .3)),
    ),
    padding: const EdgeInsets.all(5),
    child: AppText(
      text: "Held in Escrow",
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.blue1447E6,
    ),
  );
}

List<TextSpan> userTextSpan({
  String? userName,
  String? services,
  double? titleTextSize,
  double? subTitleTextSize,
}) {
  return [
    TextSpan(
      text: userName,
      style: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: titleTextSize ?? 18.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
    TextSpan(
      text: services,
      style: TextStyle(
        color: AppColors.grey6A7282,
        fontWeight: FontWeight.w500,
        fontSize: subTitleTextSize ?? 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}
