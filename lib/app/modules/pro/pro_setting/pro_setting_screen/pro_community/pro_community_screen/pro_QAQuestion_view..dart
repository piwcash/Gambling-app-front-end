import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/custom_bottom_sheet.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../widgets/app_text.dart';
import '../../../../pro_create_business_details/pro_create_business_details_controller.dart';
import '../pro_community_controller.dart';
import '../pro_community_widget/pro_community_Q&A_widget.dart';

class ProQnATabView extends GetView<ProCommunityController> {
  const ProQnATabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        yHeight(8.h),
        _subTabsWidget(),
        yHeight(8.h),
        _askQuestionSection(context),
        Expanded(child: _questionsList()),
      ],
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
        borderColor: AppColors.greyD1D5DC,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        onTap: () => BottomSheetCommon.showSheet(
          askTheCommunity(context),
          context: context,
        ),
      ),
    );
  }

  Widget _subTabsWidget() {
    ProCreateBusinessDetailsController cateroyController = Get.put(
      ProCreateBusinessDetailsController(),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28.h,
        child: GetBuilder<ProCommunityController>(
          id: 'projectSubTabs',
          builder: (ctrl) {
            return ListView.separated(
              itemCount: cateroyController.categoryModel?.data?.length ?? 0,
              scrollDirection: Axis.horizontal,
              separatorBuilder: (_, __) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                bool isActive = ctrl.selectedProjectTabIndex.value == index;
                return GestureDetector(
                  onTap: () => ctrl.updateQuestionCategory(
                    index,
                    category: cateroyController
                        .categoryModel
                        ?.data![index]
                        .categoryName,
                  ),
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
                        text:
                            cateroyController
                                .categoryModel
                                ?.data![index]
                                .categoryName ??
                            "",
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
    return GetBuilder<ProCommunityController>(
      id: 'questionsList',
      builder: (ctrl) {
        final questions = ctrl.getFilteredQuestions();

        if (questions.isEmpty) {
          return Center(
            child: AppText(
              text: 'No questions found',
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: questions.length,
          itemBuilder: (context, index) {
            final question = questions[index];
            return ProQAQuestionCard(
              userName: question['userName'] ?? 'Unknown User',
              userImage: question['userImage'] ?? 'assets/images/sample.png',
              timeAgo: question['timeAgo'] ?? '',
              question: question['question'] ?? '',
              isFastResponse: question['isFastResponse'] ?? false,
              isTrending: question['isTrending'] ?? false,
              answerAuthor: question['answerAuthor'] ?? '',
              isPro: question['isPro'] ?? false,
              answerText: question['answerText'] ?? '',
              upvotes: question['upvotes'] ?? 0,
              likes: question['likes'] ?? 0,
              answersCount: question['answersCount'] ?? 0,
              onLike: () {
                ctrl.toggleQuestionLike(question['id']);
                print("Liked question: ${question['question']}");
              },
              onViewAll: () {
                print("View all answers for: ${question['question']}");
              },
            );
          },
        );
      },
    );
  }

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
