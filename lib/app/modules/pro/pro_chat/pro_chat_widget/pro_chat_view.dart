import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/room_chat_shimmer.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/socket/socket_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/constants.dart';
import '../../../widgets/chat_message_bubble.dart';

class ProChatView extends StatefulWidget {
  const ProChatView({super.key});

  @override
  State<ProChatView> createState() => _ProChatViewState();
}

class _ProChatViewState extends State<ProChatView> {
  final socket = SocketHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonChatAppBar(
        title: Get.parameters["userName"]?.capitalize ?? "",
        actions: [AppAssets.iconsMenu.svg().paddingOnly(right: 8)],
        profile: Get.parameters['profile'] ?? "",
        onBack: () {
          Get.put(ProChatController()).leaveRoomEvent();
          Get.back();
        },
      ),
      body: GetBuilder<ProChatController>(
        init: ProChatController(),
        builder: (controller) => Column(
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
              child: Builder(
                builder: (_) {
                  if (controller.isLoadChatList) {
                    return const RoomChatShimmer();
                  }
                  final chatList = controller.roomChatModel?.data?.chat;
                  if (chatList == null || chatList.isEmpty) {
                    return Center(
                      child: AppText(
                        text: "No messages yet",
                        textSize: 14.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey6A7282,
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    reverse: true,
                    itemCount: chatList.length,
                    itemBuilder: (context, index) {
                      final data = chatList[index];
                      final currentUserId = UserStorage.getUser()?.data?.id;
                      final bool isSender = currentUserId == data.senderID;
                      return CommonChatBubble(
                        isSender: isSender,
                        imagePath: "",
                        message: data.message,
                        time: data.createdAt,
                      );
                    },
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
                    controller: controller.messageController,
                    title: "",
                    hintText: AppStrings.writeMessage,
                    prefixIcon: AppAssets.iconsAttachment.svg(),
                  ),
                ),
                xWidth(10.spMin),
                GestureDetector(
                  onTap: () {
                    final messageText = controller.messageController.text
                        .trim();
                    if (messageText.isEmpty) return;
                    final role = Storage.getValue(Constants.role);
                    final isPro = role == Roles.pro.name;
                    final receiverID = isPro
                        ? controller.roomChatModel?.data?.room?.senderID
                                  ?.toString() ??
                              ""
                        : Get.parameters["receiverID"] ?? "";
                    if (receiverID.isEmpty) return;
                    if (isPro) {
                      controller.sendMessageEventPro(receiverID: receiverID);
                    } else {
                      controller.sendMessageEventUser(receiverID: receiverID);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.yellowFDC700,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: AppAssets.iconsArrow.svg(),
                    ),
                  ),
                ),
              ],
            ).paddingOnly(bottom: 10),
          ],
        ).paddingSymmetric(horizontal: 15),
      ),
    );
  }
}
