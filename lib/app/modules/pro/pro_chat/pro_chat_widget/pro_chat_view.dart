import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:capturepro/app/modules/widgets/room_chat_shimmer.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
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
  final ProChatController controller = Get.find<ProChatController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonChatAppBar(
        title: Get.parameters["userName"]?.capitalize ?? "Not update",
        actions: [AppAssets.iconsMenu.svg(width: 24.w).paddingOnly(right: 8)],
        profile: Get.parameters['profile'] ?? "",
        onBack: () {
          controller.readMessageEvent();
          controller.closeActiveChatLocally();
          Get.back();
        },
      ),
      body: GetBuilder<ProChatController>(
        builder: (controller) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: AppText(
                text: "Today",
                textSize: 12.spMin,
                fontFamily: AppStrings.fontFamilyUrbanist,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
              ),
            ).paddingSymmetric(vertical: 15),

            /// CHAT LIST
            Expanded(
              child: Builder(
                builder: (_) {
                  if (controller.isLoadChatList) {
                    return const RoomChatShimmer();
                  }
                  final chatList = controller.chatList;
                  if (chatList.isEmpty) {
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
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    reverse: true,
                    itemCount:
                        chatList.length + (controller.isSendingImage ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (controller.isSendingImage && index == 0) {
                        return CommonChatBubble(
                          isSender: true,
                          localImagePath: controller.pendingImagePath,
                          isSending: true,
                          time: DateTime.now().toIso8601String(),
                        );
                      }
                      final chatIndex = controller.isSendingImage
                          ? index - 1
                          : index;
                      final data = chatList[chatIndex];
                      final currentUserId = UserStorage.getUser()?.data?.id;
                      final bool isSender = currentUserId == data.senderID;
                      final imagePath =
                          (data.files != null && data.files!.isNotEmpty)
                          ? data.files![0].file
                          : "";
                      return CommonChatBubble(
                        isSender: isSender,
                        imagePath: imagePath,
                        localImagePath: isSender
                            ? controller.localImagePathForFile(imagePath)
                            : null,
                        message: data.message ?? "",
                        time: data.createdAt,
                      );
                    },
                  );
                },
              ),
            ),

            /// MESSAGE INPUT
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomTitleTextfieldWidget(
                    hideTitle: true,
                    controller: controller.messageController,
                    focusNode: controller.messageFocusNode,
                    unfocusOnTapOutside: false,
                    title: "",
                    hintText: AppStrings.writeMessage,
                    prefixIcon: AppAssets.iconsAttachment.svg(),
                    onTapPreffixIcon: () {
                      controller.cameraHelper.openImagePicker(fileType: '');
                      final role = Storage.getValue(Constants.role);
                      final isPro = role == Roles.pro.name;
                      final receiverID = isPro
                          ? controller.roomChatModel?.data?.room?.senderID
                                    ?.toString() ??
                                ""
                          : Get.parameters["receiverID"] ?? "";
                      if (receiverID.isEmpty) return;
                      if (isPro) {
                        controller.receiverID = receiverID.toString();
                        controller.senderIDs = controller
                            .roomChatModel
                            ?.data
                            ?.room
                            ?.receiverID
                            .toString();
                      } else {
                        controller.receiverID = receiverID.toString();
                      }
                    },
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
                      controller.sendMessageEventPro(
                        receiverID: receiverID,
                        senderID: controller
                            .roomChatModel
                            ?.data
                            ?.room
                            ?.receiverID
                            .toString(),
                      );
                    } else {
                      controller.sendMessageEventUser(receiverID: receiverID);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.yellowFDC700,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(15),
                      child: Icon(Icons.send),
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
