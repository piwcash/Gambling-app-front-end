import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/util/exports.dart';
import '../../../../modules/widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../customer_home_widgets/cagetory_item.dart';

class CustomerCategoryView extends GetView<CustomerHomeController> {
  const CustomerCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: GetBuilder<CustomerHomeController>(
          builder: (controller) => Column(
            children: [
              // ==================== HEADER ====================
              Container(
                padding: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.greyF9FAFB,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20.r),
                  ),
                ),
                child: CommonBackAppBar(title: "Categories"),
              ),
              // ==================== CATEGORIES GRID ====================
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.refreshCategories,
                  child: Obx(() {
                    // ==================== LOADING STATE ====================
                    if (controller.isLoadCategory.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final categoryList = controller.allCategories;

                    // ==================== EMPTY STATE ====================
                    if (categoryList.isEmpty) {
                      return Center(
                        child: AppText(
                          text: "No categories available",
                          textSize: 14,
                          color: AppColors.blue4A5565,
                          fontWeight: FontWeight.w400,
                        ),
                      );
                    }

                    // ==================== GRID VIEW ====================
                    return GridView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 16.h,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 13,
                            mainAxisSpacing: 13,
                            childAspectRatio: .73,
                          ),
                      itemCount: categoryList.length,
                      itemBuilder: (context, index) {
                        final data = categoryList[index];
                        return InkWell(
                          onTap: () =>
                              controller.fetchSubCategories(data.categoryName),
                          child: CategoryItem(
                            categoryName: data.categoryName ?? "",
                            image: data.categoryPhoto ?? "",
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
