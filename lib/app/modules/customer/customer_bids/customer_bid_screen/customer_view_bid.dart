import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../../../widgets/custom_cache_network_image_widget.dart';

class CustomerViewBid extends StatelessWidget {
  const CustomerViewBid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.bidDetail),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonMaterialCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: "New Job",
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      status("Plumbing"),
                    ],
                  ),
                  AppText(
                    text: "Posted by Sarah M",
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
                          yHeight(25.spMin),
                          infoRow(
                            icon: AppAssets.iconsCalendar.svg(),
                            text: AppStrings.timeLine,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            // text: formatDeadline(""),
                            text: "Feb, 23 Thur",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue101828,
                          ),
                        ],
                      ),
                      xWidth(40.spMin),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          infoRow(
                            icon: AppAssets.iconsMapLocation.svg(),
                            text: AppStrings.location,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            text: "USA ",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue101828,
                            maxLength: 17,
                            overflow: TextOverflow.ellipsis,
                          ),
                          yHeight(25.spMin),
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
                  Row(
                    children: [
                      AppText(
                        text: "03",
                        textSize: 24.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      Spacer(),
                      AppText(
                        text: AppStrings.bidsReceive,
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                      xWidth(10.spMin),
                      acceptBid(),
                    ],
                  ),
                ],
              ),
            ),
            yHeight(20.h),
            // All Bid Listing
            AppText(
              text: AppStrings.allBid,
              textSize: 18.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w500,
              color: AppColors.blue101828,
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
                      Flexible(child: priceSection(offerBid: 300)),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.experience,
                            textSize: 12.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          yHeight(5.h),
                          AppText(
                            text: "12 years",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.completedJob,
                            textSize: 12.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          yHeight(5.h),
                          AppText(
                            text: "1245",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppStrings.responded,
                            textSize: 12.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue4A5565,
                          ),
                          yHeight(5.h),
                          AppText(
                            text: "5 minutes ago",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  description(description: "Hello brother"),
                  SizedBox(height: 15.h),
                  actionButton(status: 0, projectID: "", bidID: ""),
                ],
              ),
            ),
          ],
        ).paddingAll(15),
      ),
    );
  }
}

Widget status(String? category) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.grey6A7282.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 7),
    child: AppText(
      text: category?.capitalize ?? "",
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.blue4A5565,
    ),
  );
}

Widget infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.end,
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

Widget acceptBid() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.greyD08700.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 7),
    child: AppText(
      text: AppStrings.acceptBids,
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.grey894B00,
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
        children: [
          AppAssets.iconsStar.svg(width: 15),
          SizedBox(width: 5.sp),
          Flexible(
            child: RichText(
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: userTextSpan(
                  userName: "4.6",
                  services: ' (89 reviews)',
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

Widget priceSection({int? offerBid}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    mainAxisSize: MainAxisSize.min,
    children: [
      AppText(
        text: AppStrings.offeredPrices,
        textSize: 12.sp,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.yellowA65F00,
        overflow: TextOverflow.ellipsis,
      ),
      SizedBox(height: 8.sp),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: AppText(
          text: "\$${formatStringNumber(offerBid.toString())}",
          textSize: 24.sp,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
        ),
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
      Expanded(child: AppAssets.iconsChatBid.svg()),
      SizedBox(width: 10.w),
      Expanded(
        child: (status == 0)
            ? GestureDetector(child: AppAssets.iconsAccept.svg())
            : GestureDetector(child: AppAssets.iconsAccepted.svg()),
      ),
    ],
  );
}
