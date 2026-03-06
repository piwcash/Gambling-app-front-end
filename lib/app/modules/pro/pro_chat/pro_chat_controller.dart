import 'dart:async';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_room_chat_model.dart';
import 'package:capturepro/app/models/recent_chat_model.dart';
import 'package:capturepro/app/models/recent_chat_request_model.dart';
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
  RecentChatModel? recentChatModel;
  RecentChatRequestModel? recentChatRequestModel;

  bool isLoadChatList = true;
  bool isLoadRecentChat = true;
  bool isLoadChatRequestList = true;

  @override
  void onInit() {
    super.onInit();
    rentChatEvent();
    recentChatRequestListEvent();
    recentChatRequestListener();
    recentChatListener();
    createRoomListner();
    joinRoomListner();
    sendMessageListener();
    acceptRoomListener();
    leaveRoomListener();
  }

  /// CREATE ROOM
  Future<void> onCreateChatRoomEvent({String? receiverID}) async {
    socket.emit(SocketEmitterKeys.createRoomEvent, {
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": receiverID,
    });
  }

  /// JOIN ROOM
  Future<void> jointRoomEvent({String? roomID}) async {
    socket.emit(SocketEmitterKeys.joinRoomEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "roomID": roomID ?? this.roomID,
    });
  }

  /// SEND MESSAGE
  Future<void> sendMessageEventUser({String? receiverID}) async {
    if (roomID == null) return;
    socket.emit(SocketEmitterKeys.sendMessageEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": receiverID,
      "message": messageController.text.trim(),
      "messageType": "text",
    });
  }

  Future<void> sendMessageEventPro({String? receiverID}) async {
    if (roomID == null) return;
    socket.emit(SocketEmitterKeys.sendMessageEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": receiverID,
      "message": messageController.text.trim(),
      "messageType": "text",
    });
  }

  /// RECENT CHAT EVENT
  Future<void> rentChatEvent() async {
    socket.emit(SocketEmitterKeys.recentChatListEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "search": "",
      "type": "all",
    });
  }

  /// RECENT REQUEST EVENT
  Future<void> recentChatRequestListEvent() async {
    socket.emit(SocketEmitterKeys.recentChatRequestListEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "search": "",
    });
  }

  /// ACCEPT ROOM
  Future<void> acceptRoomEvent({String? roomID}) async {
    socket.emit(SocketEmitterKeys.acceptRoomtEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "roomID": roomID,
    });
  }

  /// LEAVE ROOM EVENT
  Future<void> leaveRoomEvent() async {
    socket.emit(SocketEmitterKeys.leaveRoomEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "roomID": roomID,
    });
  }

  // ------- SOCKET LISTNER ---------------

  /// CREATE ROOM LISTENER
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

  /// JOIN ROOM LISTENER
  void joinRoomListner() {
    socket.off(SocketListenerKeys.joinRoomListener);
    socket.on(SocketListenerKeys.joinRoomListener, (data) {
      printLog("Join Room Listener: $data");
      getRoomChat(roomID: roomID);
    });
  }

  /// SEND MESSAGE LISTENER
  void sendMessageListener() {
    socket.off(SocketListenerKeys.sendMessageListener);
    socket.on(SocketListenerKeys.sendMessageListener, (data) {
      if (data != null) {
        printLog("Message Listener: $data");
        messageController.clear();
        update();
      }
    });
  }

  /// ACCEPT ROOM LISTENER
  void acceptRoomListener() {
    socket.off(SocketListenerKeys.acceptRoomListener);

    socket.on(SocketListenerKeys.acceptRoomListener, (data) {
      printLog("Accept Room Listener: $data");

      /// Refresh both lists
      rentChatEvent();
      recentChatRequestListEvent();
      update();
    });
  }

  /// RECENT CHAT LISTENER
  void recentChatListener() {
    socket.off(SocketListenerKeys.recentChatListener);

    socket.on(SocketListenerKeys.recentChatListener, (data) {
      printLog("Recent Chat Listener: $data");
      try {
        recentChatModel = RecentChatModel.fromJson(data);
        isLoadRecentChat = false;
      } catch (e) {
        printLog("RecentChat parse error: $e");
      }
      update();
    });
  }

  /// REQUEST LISTENER
  void recentChatRequestListener() {
    socket.off(SocketListenerKeys.recentChatRequestListener);

    socket.on(SocketListenerKeys.recentChatRequestListener, (data) {
      printLog("Recent Chat Request Listener: $data");
      try {
        recentChatRequestModel = RecentChatRequestModel.fromJson(data);
        isLoadChatRequestList = false;
      } catch (e) {
        printLog("Request parse error: $e");
      }
      update();
    });
  }

  /// ROOM CHAT API
  Future<void> getRoomChat({String? roomID}) async {
    try {
      isLoadChatList = true;
      update();
      final response = await _apiHelper.postApi(Constants.getRoomChatUrl, {
        "roomID": roomID,
      });
      ApiResponse.getResponse(response);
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

  /// LEAVE ROOM LISTENER
  void leaveRoomListener() {
    socket.off(SocketListenerKeys.leaveRoomListner);
    socket.on(SocketListenerKeys.leaveRoomListner, (data) {
      printLog("Leave Room Listner: $data");
      try {} catch (e) {
        printLog("Leave Room  error: $e");
      }
      update();
    });
  }

  /// CLEANUP LISTENERS
  @override
  void onClose() {
    socket.off(SocketListenerKeys.createRoomListener);
    socket.off(SocketListenerKeys.joinRoomListener);
    socket.off(SocketListenerKeys.sendMessageListener);
    socket.off(SocketListenerKeys.recentChatListener);
    socket.off(SocketListenerKeys.recentChatRequestListener);
    socket.off(SocketListenerKeys.acceptRoomListener);
    socket.off(SocketListenerKeys.leaveRoomListner);
    super.onClose();
  }
}
