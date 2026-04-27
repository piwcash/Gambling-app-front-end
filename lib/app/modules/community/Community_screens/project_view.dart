import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../pro/pro_create_business_details/pro_create_business_details_controller.dart';
import '../../widgets/app_text.dart';
import '../community_widgets/community_projects_widget.dart';

class ProjectsTabView extends GetView<CommunityController> {
  const ProjectsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommunityController>(
      builder: (controller) => Column(
        children: [
          _askCommunitySection(),
          const Divider(),
          yHeight(8.h),
          _subTabsWidget(),
          yHeight(8.h),
          Expanded(child: _projectsList()),
        ],
      ),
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

  Widget _projectsList() {
    return GetBuilder<CommunityController>(
      id: 'projectsList',
      builder: (ctrl) {
        if (controller.isLoadPost) {
          return Center(child: CircularProgressIndicator(color: Colors.amber));
        }
        if (controller.customerPostListModel?.data?.isEmpty ?? false) {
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
          itemCount: controller.customerPostListModel?.data?.length ?? 0,
          itemBuilder: (context, index) {
            final project = controller.customerPostListModel?.data?[index];
            return GestureDetector(
              onTap: () => controller.communityPostDetail(id: project.id ?? 0),
              child: ProjectCard(
                title: project?.title ?? 'Untitled Project',
                imageAsset:
                    "${Constants.profileDocumentPathUrl}/${project?.files?.first.file}",
                price: "\$${project?.amount}",
                completionTime: completeAt(project!.completeAt ?? ""),
                location: 'Unknown Location',
                likes: 0,
                onAskAboutThis: () {},
                onLike: () {},
              ),
            );
          },
        );
      },
    );
  }
}
