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
          const Divider(),
          yHeight(8.h),
          _subTabsWidget(),
          Expanded(child: _projectsList()),
        ],
      ),
    );
  }

  Widget _subTabsWidget() {
    final categoryController =
        Get.isRegistered<ProCreateBusinessDetailsController>()
        ? Get.find<ProCreateBusinessDetailsController>()
        : Get.put(ProCreateBusinessDetailsController());

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
      child: SizedBox(
        height: 28.h,
        child: GetBuilder<ProCreateBusinessDetailsController>(
          builder: (ctrl) {
            final categories = categoryController.categoryModel?.data ?? [];
            final manualTabs = ["All", "Near Me"];
            return ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: categories.length + manualTabs.length,
              separatorBuilder: (_, _) => xWidth(8.spMin),
              itemBuilder: (context, index) {
                String categoryName;
                if (index < manualTabs.length) {
                  categoryName = manualTabs[index];
                } else {
                  categoryName =
                      categories[index - manualTabs.length].categoryName ?? "";
                }
                bool isActive =
                    controller.selectedProjectTabIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    controller.setSelectedProjectTab(
                      index,
                      category: categoryName,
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
                        text: categoryName,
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
            if (project == null) return const SizedBox.shrink();
            final String fileName = (project.files?.isNotEmpty ?? false)
                ? (project.files!.first.file ?? "")
                : "";
            return GestureDetector(
              onTap: () => controller.communityPostDetail(id: project.id ?? 0),
              child: ProjectCard(
                title: project.title ?? 'Untitled Project',
                imageAsset: fileName.isNotEmpty
                    ? "${Constants.profileDocumentPathUrl}/$fileName"
                    : "",
                price: "\$${project.amount}",
                completionTime: completeAt(project.completeAt ?? ""),
                location: project.location ?? 'Unknown',
                likes: project.likesCount ?? 0,
                onAskAboutThis: () {},
                isLike: project.isLike ?? 0,
                onLike: () {
                  if (project.isLike == 0) {
                    controller.postLike(
                      communityID: project.id.toString(),
                      projectId: project.id,
                    );
                  } else {
                    controller.postUnLike(
                      communityID: project.id.toString(),
                      projectId: project.id,
                    );
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}
