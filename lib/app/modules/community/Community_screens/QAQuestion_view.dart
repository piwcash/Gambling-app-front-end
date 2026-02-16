import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:capturepro/app/modules/widgets/ask_community_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_text.dart';
import '../community_widgets/community_Q&A_widget.dart';

class QnATabView extends GetView<CommunityController> {
  const QnATabView({super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _askQuestionSection(context),
        const Divider(),
        yHeight(4.h),
        _subTabsWidget(),
        yHeight(8.h),
        _askCommunityButton(context),
        yHeight(8.h),
        Expanded(
          child: _questionsList(),
        ),
      ],
    );
  }

  Widget _askQuestionSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
      child: Row(
        children: [
          AppText(
            text: "Have a question?",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          xWidth(8.w),
          Expanded(

            child: TextField(
              decoration: InputDecoration(
                hintText: "Ask the community",
                hintStyle: TextStyle(
                  fontSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
            ),
          ),

          xWidth(8.w),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (_) => const AskCommunitySheet(),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.yellowFDC700,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: AppText(
                text: "Ask",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _subTabsWidget() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(9, 4, 9, 4),
      child: SizedBox(
        height: 28,
        child: GetBuilder<CommunityController>(
          id: 'qnaSubTabs',
          builder: (ctrl) {
            return ListView.separated(
              itemCount: ctrl.qnaSubTabs.length,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                bool isActive = ctrl.selectedQnaTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    ctrl.setSelectedQnaTab(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.yellowFDC700 : AppColors
                          .white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isActive
                            ? AppColors.yellowFDC700
                            : AppColors.grey6A7282.withValues(alpha: 0.3),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: AppText(
                      text: ctrl.qnaSubTabs[index],
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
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

  Widget _askCommunityButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap:
            () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            isScrollControlled: true,
            builder: (_) => AskCommunitySheet(),
          );
        },
        child: Container(
          width: double.infinity,
          height: 40,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.greyD1D5DC,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add,
                size: 20,
                color: AppColors.black,
              ),
              xWidth(6.spMin),
              AppText(
                text: 'Ask the Community',
                textSize: 15.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _questionsList() {
    return GetBuilder<CommunityController>(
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
            return QAQuestionCard(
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
}