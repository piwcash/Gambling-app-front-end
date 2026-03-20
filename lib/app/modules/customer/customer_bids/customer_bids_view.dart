import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/constants.dart';
import '../../widgets/customer_bid_shimmer.dart';
import 'customer_bids_controller.dart';

class CustomerBidsView extends GetView<CustomerBidsController> {
  const CustomerBidsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: GetBuilder<CustomerBidsController>(
          init: CustomerBidsController(),
          builder: (controller) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.greyF9FAFB,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20.r),
                  ),
                ),
                child: CustomerDashboardHeader(),
              ),
              yHeight(10.h),
              // Title
              AppText(
                text: "Received Bids",
                textSize: 20.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
              ).marginSymmetric(horizontal: 18),
              yHeight(5.h),
              // List of received bids
              if (controller.isLoadUserJob) ...{
                CustomerBidShimmer(),
              } else if ((controller.customerBidModel?.data ?? []).isEmpty) ...{
                Expanded(
                  child: Center(
                    child: AppText(
                      text: "No Bids Found",
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                  ),
                ),
              } else ...{
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.customerBidModel?.data?.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      var data = controller.customerBidModel?.data?[index];
                      return CommonMaterialCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                profileImage(data?.user?.photo),
                                xWidth(10.w),
                                Expanded(
                                  child: userInfo(
                                    userName: data?.user?.fullName ?? "",
                                    category: data?.project?.title ?? "",
                                  ),
                                ),
                                xWidth(6.w),
                                Flexible(
                                  child: priceSection(
                                    offerBid: data?.bidAmount ?? 0,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15.h),
                            description(description: data?.description ?? ""),
                            SizedBox(height: 15.h),
                            actionButton(
                              status: data?.status ?? 0,
                              controller: controller,
                              projectID: data?.projectId.toString() ?? "",
                              bidID: data?.id.toString() ?? "",
                              userName: data?.user?.fullName ?? "",
                              profile: data?.user?.photo ?? "",
                              receiverID: data?.user?.id.toString() ?? "",
                            ),
                          ],
                        ),
                      ).paddingSymmetric(horizontal: 15, vertical: 8.h);
                    },
                  ),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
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
  return CustomCacheNetworkImage(
    img: (images == null || images.isEmpty)
        ? ""
        : "${Constants.profilePhotoPathUrl}/$images",
    shape: ImageShape.circle,
    size: 50.w,
  );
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

      SizedBox(height: 5.h),

      Row(
        children: [
          Icon(Icons.circle, size: 5, color: AppColors.grey6A7282),
          SizedBox(width: 5.sp),
          Expanded(
            child: AppText(
              text: category?.capitalize ?? "",
              textSize: 14.sp,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
              overflow: TextOverflow.ellipsis,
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
    text: description?.capitalize ?? "",
    textSize: 13.sp,
    fontFamily: AppStrings.fontFamilyRocGrotesk,
    fontWeight: FontWeight.w400,
    color: AppColors.blue4A5565,
    overflow: TextOverflow.ellipsis,
  );
}

Widget actionButton({
  int? status,
  CustomerBidsController? controller,
  String? projectID,
  String? bidID,
  String? userName,
  String? profile,
  String? receiverID,
}) {
  return Row(
    children: [
      Expanded(
        child: GestureDetector(
          onTap: () {
            final chatController = Get.isRegistered<ProChatController>()
                ? Get.find<ProChatController>()
                : Get.put(ProChatController());
            chatController.onCreateChatRoomEvent(receiverID: receiverID);
            Get.toNamed(
              Routes.PRO_CHAT,
              parameters: {
                "userName": userName!,
                "profile": profile!,
                "receiverID": receiverID!,
              },
            );
          },
          child: AppAssets.iconsChatBid.svg(),
        ),
      ),
      SizedBox(width: 10.w),
      Expanded(
        child: (status == 0)
            ? GestureDetector(
                onTap: () => controller?.changeBidStatusCall(
                  projectID: projectID,
                  bidID: bidID,
                ),
                child: AppAssets.iconsAccept.svg(),
              )
            : GestureDetector(
                onTap: () => Get.toNamed(Routes.CUSTOMER_VIEW_BID),
                child: AppAssets.iconsViewBid.svg(),
              ),
      ),
    ],
  );
}
