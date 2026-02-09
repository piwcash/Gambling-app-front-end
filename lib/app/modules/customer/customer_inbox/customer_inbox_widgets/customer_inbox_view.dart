import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/app_assets.dart';
import '../../../../routes/app_pages.dart';
import '../../../pro/pro_chat/pro_chat_widget/pro_recent_chat_list_item.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/chat_message_bubble.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../../../widgets/title_textfield_widget.dart';
import '../customer_inbox_controller.dart';
import 'customer_recent_inbox_list_item.dart';

class CustomerInboxView extends StatelessWidget {
  const CustomerInboxView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonChatAppBar(
        title: "Christina Wang",
        actions: [AppAssets.iconsMenu.svg().paddingOnly(right: 8)],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentGeometry.center,
            child: AppText(
              text: "Today",
              textSize: 12.spMin,
              fontFamily: AppStrings.fontFamilyUrbanist,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
          ).paddingSymmetric(vertical: 15),

          //Messages section
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 6,
              itemBuilder: (context, index) {
                final bool isSender = index.isEven;
                return CommonChatBubble(
                  isSender: isSender,
                  imagePath: index == 2 ? AppStrings.userImageUrl : null,
                );
              },
            ),
          ),

          // Sending messages
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomTitleTextfieldWidget(
                  hideTitle: true,
                  controller: TextEditingController(),
                  title: "",
                  hintText: AppStrings.writeMessage,
                  prefixIcon: AppAssets.iconsAttachment.svg(),
                ),
              ),
              xWidth(10.spMin),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.yellowFDC700,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: AppAssets.iconsArrow.svg(),
                ),
              ),
            ],
          ).paddingOnly(bottom: 10),
        ],
      ).paddingSymmetric(horizontal: 15),
    );
  }
}
