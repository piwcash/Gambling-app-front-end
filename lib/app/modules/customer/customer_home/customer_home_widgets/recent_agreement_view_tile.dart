import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/customer_accept_bid_model.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/constants.dart';
import '../../customer_more/customer_agreement/customer_agreement_controller.dart';

class RecentAgreementViewTile extends StatelessWidget {
  final AcceptedBids? data;
  const RecentAgreementViewTile({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: context.width * 0.86,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                CommonPaddingContainer(
                  padding: EdgeInsets.all(15.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 0, left: 0),
                        child: CustomCacheNetworkImage(
                          img:
                              "${Constants.profilePhotoPathUrl}/${data?.user?.photo ?? ""}",
                          shape: ImageShape.circle,
                          size: 45.w,
                        ),
                      ),
                      xWidth(10.w),
                      Padding(
                        padding: const EdgeInsets.only(left: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                AppText(
                                  text: data?.user?.fullName?.capitalize ?? "",
                                  textSize: 18.spMin,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                ),
                                xWidth(5.spMin),
                                AppText(
                                  text: '(Pro)',
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.blue4A5565,
                                  textSize: 12.spMin,
                                ),
                              ],
                            ),
                            yHeight(2.spMin),
                            Row(
                              children: [
                                AppAssets.iconsShineStar.png(width: 14),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: AppText(
                                    text: " 5",
                                    textSize: 14.spMin,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    color: AppColors.black,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: AppText(
                                    text: " (84 reviews)",
                                    textSize: 14.spMin,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                                    color: AppColors.blue4A5565,
                                  ),
                                ),
                                xWidth(10.spMin),
                              ],
                            ),
                            yHeight(5.spMin),
                            Row(
                              children: [
                                AppAssets.iconsDot.svg(width: 4),
                                xWidth(5.spMin),
                                AppText(
                                  text: "Agreed Amount:",
                                  textSize: 14.spMin,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue4A5565,
                                ),
                                AppText(
                                  text: data?.bidAmount?.toString() ?? "",
                                  textSize: 14.spMin,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue101828,
                                ),
                              ],
                            ),
                            yHeight(4.spMin),
                            Row(
                              children: [
                                AppAssets.iconsDot.svg(),
                                xWidth(5.spMin),
                                AppText(
                                  text: "Category:",
                                  textSize: 14.spMin,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue4A5565,
                                ),
                                AppText(
                                  text: data?.project?.category ?? "",
                                  textSize: 14.spMin,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue101828,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 6,
                  top: 5,
                  child: Icon(Icons.close, size: 15),
                ),
              ],
            ),
            SizedBox(
              width: 330,
              height: 43,
              child: GestureDetector(
                onTap: () {
                  final projectId = data?.project?.id;
                  final bidId = data?.id;
                  final receiverId = data?.user?.id;

                  if (projectId == null) {
                    Get.snackbar("Error", "Project id is missing.");
                    return;
                  }
                  if (bidId == null) {
                    Get.snackbar("Error", "Bid id is missing.");
                    return;
                  }
                  if (receiverId == null) {
                    Get.snackbar("Error", "Receiver id is missing.");
                    return;
                  }

                  final agreementController =
                      Get.isRegistered<CustomerAgreementController>()
                      ? Get.find<CustomerAgreementController>()
                      : Get.put(CustomerAgreementController());

                  // Initialize from accepted bid first
                  agreementController.initializeFromAcceptedBid(data);

                  // Then make the API call
                  agreementController.customerAcceptBidCall(
                    flow: AgreementEntryFlow.bidAction,
                    projectId: projectId,
                    bidId: bidId,
                    receiverId: receiverId,
                  );
                },
                child: AppAssets.iconsAgreementButton.svg(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
