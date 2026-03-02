import 'package:flutter/material.dart';
import '../../../widgets/common_back_app_bar.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_cache_network_image_widget.dart';

class CustomerQuotesListView extends StatelessWidget {
  const CustomerQuotesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.bidDetail),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: "New Job",
              textSize: 18.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
              color: AppColors.blue101828,
            ),
            yHeight(5.h),
            AppText(
              text: "Fixed leaking kitchen sink and replace.",
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
            yHeight(20.spMin),
            // Budget || Location || Timeline
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    infoRow(
                      icon: AppAssets.iconsDollar.svg(),
                      text: AppStrings.budget,
                    ),
                    yHeight(10.spMin),
                    AppText(
                      text: "\$${234} - \$${453}",
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blue101828,
                    ),
                  ],
                ),
                xWidth(50.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    infoRow(
                      icon: AppAssets.iconsTimes.svg(),
                      text: AppStrings.posted,
                    ),
                    yHeight(10.spMin),
                    AppText(
                      text: "4 day ago",
                      // text: timeAgoChat(
                      //   controller.jobDetailModel?.data?.createdAt ?? "",
                      // ),
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blue101828,
                    ),
                  ],
                ),
              ],
            ),
            yHeight(25.h),
            // All Quotes Recieved
            AppText(
              text: AppStrings.quotesReceived,
              textSize: 18.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
              color: AppColors.blue101828,
            ),
            yHeight(5.h),
            AppText(
              text: "Compare and choose the best professional",
              textSize: 12.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.blue4A5565,
            ),
            yHeight(15.h),
            CommonMaterialCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      profileImage(""),
                      xWidth(10.w),
                      Expanded(
                        child: userInfo(
                          userName: "Johnson",
                          category: "Cleaning",
                        ),
                      ),
                      xWidth(6.w),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  description(description: "Hello brother"),
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.price,
                            textSize: 12.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          yHeight(5.h),
                          AppText(
                            text: "\$798",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                      xWidth(40.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.estimateTIme,
                            textSize: 12.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          yHeight(5.h),
                          AppText(
                            text: "1-2 hours",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                    ],
                  ),
                  AppAssets.iconsLine.svg().paddingSymmetric(vertical: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppStrings.available,
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blue4A5565,
                      ),
                      xWidth(5.w),
                      AppText(
                        text: "Tomorrow at 9 AM",
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                  yHeight(15.h),
                  actionButton(status: 0, projectID: "", bidID: ""),
                ],
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 18),
      ),
    );
  }
}

Widget infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      icon,
      xWidth(8.w),
      AppText(
        text: text,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.grey6A7282,
      ),
    ],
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
        fontSize: titleTextSize ?? 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
    TextSpan(
      text: services,
      style: TextStyle(
        color: AppColors.grey6A7282,
        fontWeight: FontWeight.w400,
        fontSize: subTitleTextSize ?? 14.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
      ),
    ),
  ];
}

Widget profileImage(String? images) {
  return CustomCacheNetworkImage(img: "", shape: ImageShape.circle, size: 50.w);
}

Widget userInfo({String? userName, String? category}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: userName?.capitalize ?? "",
        textSize: 20.sp,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w700,
        overflow: TextOverflow.ellipsis,
      ),
      SizedBox(height: 5.h),

      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: RichText(
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: userTextSpan(
                  userName: "⭐ 4.6",
                  services: ' (89 reviews)',
                ),
              ),
            ),
          ),
          xWidth(5.w),
          AppAssets.iconsMilestoneCheck.svg(width: 18),
          xWidth(5.w),
          AppText(
            text: "343 jobs",
            textSize: 14.sp,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ],
      ),
    ],
  );
}

Widget description({String? description}) {
  return AppText(
    text: description ?? "",
    textSize: 13.sp,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    fontWeight: FontWeight.w400,
    color: AppColors.blue4A5565,
    overflow: TextOverflow.ellipsis,
  );
}

Widget actionButton({int? status, String? projectID, String? bidID}) {
  return Row(
    children: [
      Expanded(
        child: CustomButton(
          height: 43,
          title: AppStrings.message,
          backGroundColor: AppColors.white,
          borderRadius: 12,
          borderWidth: 1,
          textSize: 16.spMin,
          textFontWeight: FontWeight.w500,
          borderColor: AppColors.greyD1D5DC,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
        ),
      ),
      15.horizontalSpace,
      Expanded(
        child: CustomButton(
          height: 43,
          backGroundColor: AppColors.yellowFDC700,
          borderRadius: 12,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          textFontWeight: FontWeight.w500,
          textSize: 16.spMin,
          title: AppStrings.acceptQuotes,
        ),
      ),
    ],
  );
}
