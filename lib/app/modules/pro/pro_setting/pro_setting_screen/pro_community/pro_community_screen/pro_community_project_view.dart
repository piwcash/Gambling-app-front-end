import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/app_text.dart';
import '../pro_community_controller.dart';
import '../pro_community_widget/pro_community_projects_widget.dart';

class ProProjectsTabView extends GetView<CommunityController> {
  const ProProjectsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _askCommunitySection(),
        const Divider(),
        yHeight(8.h),
        _subTabsWidget(),
        yHeight(8.h),
        Expanded(child: _projectsList()),
      ],
    );
  }

  Widget _askCommunitySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
      child: Row(
        children: [
          AppText(
            text: AppStrings.askTheCommunity,
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          xWidth(8.w),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Ask here",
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
          const Spacer(),
          GestureDetector(
            onTap: () {
              // TODO: Navigate to create post screen
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.yellowFDC700,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: AppText(
                text: AppStrings.post,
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
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28.h,
        child: GetBuilder<ProCommunityController>(
          id: 'projectSubTabs',
          builder: (ctrl) {
            return ListView.separated(
              itemCount: ctrl.projectSubTabs.length,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                bool isActive = ctrl.selectedProjectTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    ctrl.setSelectedProjectTab(index);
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
                    alignment: Alignment.center,
                    child: AppText(
                      text: ctrl.projectSubTabs[index],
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

  Widget _projectsList() {
    return GetBuilder<ProCommunityController>(
      id: 'projectsList',
      builder: (ctrl) {
        final projects = ctrl.getFilteredProjects();

        if (projects.isEmpty) {
          return Center(
            child: AppText(
              text: AppStrings.noProjectFound,
              textSize: 16.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: projects.length,
          itemBuilder: (context, index) {
            final project = projects[index];
            return ProProjectCard(
              title: project['title'] ?? 'Untitled Project',
              imageAsset: project['imageAsset'] ?? '',
              price: project['price'] ?? '\$0',
              completionTime: project['completionTime'] ?? 'Unknown',
              location: project['location'] ?? 'Unknown Location',
              likes: project['likes'] ?? 0,
              onAskAboutThis: () {
                print("Ask about project: ${project['title']}");
              },
              onLike: () {
                ctrl.toggleProjectLike(project['id']);
                print("Liked project: ${project['title']}");
              },
            );
          },
        );
      },
    );
  }
}
