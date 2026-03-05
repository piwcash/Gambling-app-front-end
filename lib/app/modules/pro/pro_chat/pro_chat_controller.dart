import 'dart:async';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_room_chat_model.dart';
import 'package:capturepro/socket/socket_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/storage/get_storage.dart';

class ProChatController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  final socket = SocketHelper().getSocket();
  String? roomID;
  TextEditingController messageController = TextEditingController();
  RoomChatModel? roomChatModel;
  bool isLoadChatList = true;

  @override
  void onInit() async {
    rentChatEvent();
    recentChatListener();
    createRoomListner();
    joinRoomListner();
    sendMessageListener();
    super.onInit();
  }

  // <<<<<<<<<<<<<<<<<<<<<<<<<< SOCKET EVENT >>>>>>>>>>>>>>>>>>>>>>>>>

  // Create room event
  FutureOr<void> onCreateChatRoomEvent({String? receiverID}) async {
    try {
      socket.emit(SocketEmitterKeys.createRoomEvent, {
        {"senderID": UserStorage.getUser()?.data?.id, "receiverID": receiverID},
      });
    } catch (e) {
      printLog("Error: $e");
    }
    return null;
  }

  // Join room event
  FutureOr<void> jointRoomEvent() async {
    try {
      socket.emit(SocketEmitterKeys.joinRoomEvent, {
        {"userID": UserStorage.getUser()?.data?.id, "roomID": roomID},
      });
    } catch (e) {
      printLog("Error: $e");
    }
    return null;
  }

  // Send message event (TEXT)
  FutureOr<void> sendMessageEvent({String? receiverID}) async {
    try {
      socket.emit(SocketEmitterKeys.sendMessageEvent, {
        {
          "roomID": roomID,
          "senderID": UserStorage.getUser()?.data?.id,
          "receiverID": receiverID,
          "message": messageController.text.trim(),
          "messageType": "text",
        },
      });
    } catch (e) {
      printLog("Error: $e");
    }
    return null;
  }

  // Recent Chat Listing Event
  FutureOr<void> rentChatEvent() async {
    try {
      socket.emit(SocketEmitterKeys.recentChatListEvent, {
        {
          "userID": UserStorage.getUser()?.data?.id,
          "search": "",
          "type": "all",
        },
        printLog("Create recent chat event"),
      });
    } catch (e) {
      printLog("Error: $e");
    }
    return null;
  }

  // <<<<<<<<<<<<<<<<<< SOCKET Listner >>>>>>>>>>>>>>>>

  // Create room listener
  void createRoomListner() {
    socket.off(SocketListenerKeys.createRoomListener);
    socket.on(SocketListenerKeys.createRoomListener, (data) {
      printLog("Create Room Listener: $data");
      if (data != null) {
        roomID = data['data']['roomID'];
        jointRoomEvent();
        getRoomChat(roomID: roomID);
        update();
      }
    });
  }

  // Join Room listner
  void joinRoomListner() {
    socket.off(SocketListenerKeys.joinRoomListener);
    socket.on(SocketListenerKeys.joinRoomListener, (data) {
      printLog("Join Room Listner: $data");
    });
  }

  // Send message listner
  void sendMessageListener() {
    socket.off(SocketListenerKeys.sendMessageListener);
    socket.on(SocketListenerKeys.sendMessageListener, (data) {
      if (data != null) {
        printLog("Individual mgs listner: $data");
        messageController.clear();
        update();
      }
    });
  }

  // Get Room Chat API Listing
  Future<void> getRoomChat({String? roomID}) async {
    try {
      isLoadChatList = true;
      update();
      final response = await _apiHelper.postApi(Constants.getRoomChatUrl, {
        "roomID": roomID,
      });
      ApiResponse.getResponse(response);
      isLoadChatList = false;
      roomChatModel = RoomChatModel.fromJson(response.body);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadChatList = false;
      update();
    }
  }

  // Recent Chat listner
  void recentChatListener() {
    socket.off(SocketListenerKeys.recentChatListener);
    socket.on(SocketListenerKeys.recentChatListener, (data) {
      printLog("Join recent chat Listner: $data");
    });
  }
}
