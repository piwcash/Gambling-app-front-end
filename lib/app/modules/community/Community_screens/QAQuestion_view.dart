import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:capturepro/app/modules/widgets/custom_bottom_sheet.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../pro/pro_create_business_details/pro_create_business_details_controller.dart';
import '../../pro/pro_setting/pro_setting_screen/pro_community/pro_community_widget/pro_community_Q&A_widget.dart';
import '../../widgets/app_text.dart';

class QnATabView extends GetView<CommunityController> {
  const QnATabView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommunityController>(
      builder: (controller) => Column(
        children: [
          yHeight(8.h),
          _subTabsWidget(),
          yHeight(8.h),
          _askQuestionSection(context),
          Expanded(child: _questionsList()),
        ],
      ),
    );
  }

  Widget _askQuestionSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
      child: CustomButton(
        height: 40,
        title: "+ ${AppStrings.askTheCommunity}",
        backGroundColor: AppColors.white,
        borderRadius: 12,
        borderWidth: 1,
        textSize: 14.spMin,
        textFontWeight: FontWeight.w500,
        borderColor: const Color.from(
          alpha: 1,
          red: 0.82,
          green: 0.835,
          blue: 0.863,
        ),
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        onTap: () => BottomSheetCommon.showSheet(
          askTheCommunity(context),
          context: context,
        ),
      ),
    );
  }

  Widget _subTabsWidget() {
    Get.put(ProCreateBusinessDetailsController());
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28.h,
        child: GetBuilder<ProCreateBusinessDetailsController>(
          // Now this GetBuilder listens to the correct controller
          builder: (ctrl) {
            final categories = ctrl.categoryModel?.data ?? [];
            return ListView.separated(
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              separatorBuilder: (_, __) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                bool isActive =
                    controller.selectedProjectTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    // Update selected tab index in CommunityController
                    controller.selectedProjectTabIndex.value = index;
                    controller.update();
                    controller.setSelectedProjectTab(
                      index,
                      category: categories[index].categoryName,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.yellowFDC700
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isActive
                            ? AppColors.yellowFDC700
                            : AppColors.grey6A7282.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Center(
                      child: AppText(
                        text: categories[index].categoryName ?? "",
                        textSize: 14.spMin,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _questionsList() {
    return GetBuilder<CommunityController>(
      id: 'questionsList',
      builder: (ctrl) {
        if (controller.isLoadQuestion) {
          return Center(child: CircularProgressIndicator(color: Colors.amber));
        }
        if (controller.questiongListingModel?.data?.isEmpty ?? false) {
          return Center(
            child: AppText(
              text: AppStrings.noProjectFound,
              textSize: 16.spMin,
              color: AppColors.grey6A7282,
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: controller.questiongListingModel?.data?.length ?? 0,
          itemBuilder: (context, index) {
            // final question = questions[index];
            final question = controller.questiongListingModel?.data?[index];
            final answerList = question?.answers?.reversed ?? [];
            return ProQAQuestionCard(
              userName: question?.user?.fullName ?? "",
              userImage:
                  "${Constants.profilePhotoPathUrl}/${question?.user?.photo ?? ""}",
              timeAgo: timeAgoChat(question?.createdAt ?? ""),
              question: question?.question ?? '',
              isFastResponse: true,
              isTrending: true,
              isPro: true,
              answerAuthor: answerList.isNotEmpty
                  ? question?.user?.fullName ?? ""
                  : "",
              answerText: answerList.isNotEmpty
                  ? answerList.first.answers ?? ""
                  : "",
              upvotes: 0,
              ownerImage: answerList.isNotEmpty
                  ? question?.user?.photo ?? ""
                  : "",
              likes: question?.likesCount ?? 0,
              answersCount: 2,
              allAnser: question?.answers ?? [],
              onLike: () {
                if (question?.isLike == 0) {
                  controller.likeQuestion(
                    questionId: question?.id.toString(),
                    projectId: question?.id,
                  );
                } else {
                  controller.unLikeQuestion(
                    questionId: question?.id.toString(),
                    projectId: question?.id,
                  );
                }
              },

              answerController: controller.getController(question?.id ?? index),
              onSend: () {
                if (controller.answer[question?.id]?.text.isNotEmpty ?? true) {
                  controller.addAnswerCall(questionID: question?.id ?? 0);
                }
              },
            );
          },
        );
      },
    );
  }

  // ASK THE COMMUNITY
  Widget askTheCommunity(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          yHeight(15.h),
          Row(
            children: [
              Expanded(
                child: AppText(
                  text: AppStrings.askTheCommunity,
                  textSize: 22.spMin,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(onTap: Get.back, child: Icon(Icons.close)),
            ],
          ),
          15.verticalSpace,
          CustomTitleTextfieldWidget(
            controller: controller.askTheCommunity,
            title: AppStrings.question,
            hintText: AppStrings.enterQuestion,
            minLines: 5,
            maxLines: 5,
          ),

          /// Submit
          CustomButton(
            title: AppStrings.submit,
            onTap: () {
              if (controller.askTheCommunity.text.isNotEmpty) {
                controller.askTheCommunityCall();
              }
            },
          ),
        ],
      ).paddingSymmetric(horizontal: 18),
    );
  }
}
