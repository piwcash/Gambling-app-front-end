import 'dart:async';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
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
import '../../../common/storage/storage.dart';
import '../../../common/util/enums.dart';

class ProChatController extends GetxController
    implements CameraOnCompleteListener {
  final ApiHelper _apiHelper = ApiHelper.to;
  final socket = SocketHelper().getSocket();

  String? roomID;
  String? receiverID;
  String? senderIDs;

  List<Chat> chatList = [];
  TextEditingController messageController = TextEditingController();
  TextEditingController chatSearchText = TextEditingController();

  late CameraHelper cameraHelper;
  RoomChatModel? roomChatModel;
  RecentChatModel? recentChatModel;
  RecentChatRequestModel? recentChatRequestModel;

  RxString generateImg = "".obs;
  bool isLoadChatList = true;
  bool isLoadRecentChat = true;
  bool isLoadChatRequestList = true;
  Timer? _searchDebounce;
  String searchQuery = "";

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
    rentChatEvent();
    recentChatRequestListEvent();
    recentChatRequestListener();
    recentChatListener();
    createRoomListner();
    joinRoomListner();
    unReadMessageListener();
    unReadMessageEvent();
    sendMessageListener();
    sendFileListener();
    acceptRoomListener();
    leaveRoomListener();
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    uploadFile(file);
    update();
  }

  void onSearchChanged(String? value) {
    searchQuery = (value ?? "").trim();
    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(milliseconds: 450), () {
      isLoadRecentChat = true;
      isLoadChatRequestList = true;
      rentChatEvent();
      recentChatRequestListEvent();
      update();
    });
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

  Future<void> sendMessageEventPro({
    String? receiverID,
    String? senderID,
  }) async {
    if (roomID == null) return;
    print("receiverid __>$receiverID");
    print("senderid -->${UserStorage.getUser()?.data?.id}");
    print("sender -->$senderID");
    socket.emit(SocketEmitterKeys.sendMessageEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": receiverID == senderID ? receiverID : senderID,
      "message": messageController.text.trim(),
      "messageType": "text",
    });
  }

  /// RECENT CHAT EVENT
  Future<void> rentChatEvent() async {
    socket.emit(SocketEmitterKeys.recentChatListEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "search": searchQuery,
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

  Future<void> refreshChatOverview({bool includeRequests = false}) async {
    rentChatEvent();
    unReadMessageEvent();
    if (includeRequests) {
      recentChatRequestListEvent();
    }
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

  /// READ MESSAGE EVENT
  Future<void> readMessageEvent() async {
    socket.emit(SocketEmitterKeys.readMessageEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "roomID": roomID,
    });
  }

  /// UN-READ MESSAGE EVENT
  Future<void> unReadMessageEvent() async {
    socket.emit(SocketEmitterKeys.unreadMessageCountEvent, {
      "userID": UserStorage.getUser()?.data?.id,
    });
  }

  /// UN-READ MESSAGE EVENT
  Future<void> sendingFileProEvent() async {
    socket.emit(SocketEmitterKeys.sendingFileEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": receiverID == senderIDs ? receiverID : senderIDs,
      "files": [generateImg.value],
      "messageType": "file",
    });
  }

  // ------------ SOCKET LISTNER -------------------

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
      readMessageListener();
      unReadMessageListener();
    });
  }

  /// SEND MESSAGE LISTENER
  void sendMessageListener() {
    socket.off(SocketListenerKeys.sendMessageListener);
    socket.on(SocketListenerKeys.sendMessageListener, (data) {
      printLog("Message Listener: $data");
      if (data == null) return;
      try {
        Chat newMessage = Chat.fromJson(data["data"]);
        bool exists = chatList.any((element) => element.id == newMessage.id);
        if (!exists) {
          chatList.insert(0, newMessage);
        }
        messageController.clear();
        refreshChatOverview();
        update();
      } catch (e) {
        Get.snackbar("Error", e.toString());
      }
    });
  }

  /// ACCEPT ROOM LISTENER
  void acceptRoomListener() {
    socket.off(SocketListenerKeys.acceptRoomListener);
    socket.on(SocketListenerKeys.acceptRoomListener, (data) {
      printLog("Accept Room Listener: $data");

      /// Refresh both lists
      refreshChatOverview(includeRequests: true);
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
        acceptRoomListener();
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
        update();
      } catch (e) {
        printLog("Request parse error: $e");
      }
      update();
    });
  }

  /// READ MESSAGE LISTENER
  void readMessageListener() {
    socket.off(SocketListenerKeys.readMessageListener);
    socket.on(SocketListenerKeys.readMessageListener, (data) {
      printLog("Read Message Listener: $data");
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
      chatList = roomChatModel?.data?.chat ?? [];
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
      roomID = null;
      roomChatModel = null;
      chatList.clear();
      messageController.clear();
      refreshChatOverview(includeRequests: true);
      update();
    });
  }

  ///UN-READ MESSAGE COUNT LISTENER
  void unReadMessageListener() {
    socket.off(SocketListenerKeys.unreadMessageCountListener);
    socket.on(SocketListenerKeys.unreadMessageCountListener, (data) {
      printLog("Unread message count listner: $data");
      rentChatEvent();
      update();
    });
  }

  /// SENDING FILE LISTENER
  void sendFileListener() {
    socket.off(SocketListenerKeys.sendingFileListener);
    socket.on(SocketListenerKeys.sendingFileListener, (data) {
      if (data == null) return;
      try {
        Chat newMessage = Chat.fromJson(data["data"]);
        bool exists = chatList.any((element) => element.id == newMessage.id);
        if (!exists) {
          chatList.insert(0, newMessage);
        }
        refreshChatOverview();
        update();
      } catch (e) {
        Get.snackbar("Error", e.toString());
      }
    });
  }

  /// UPLOAD FILE API
  Future<void> uploadFile(String? imagePath) async {
    FormData formData = FormData({
      "files[]": MultipartFile(imagePath, filename: imagePath!.split('/').last),
    });
    try {
      update();
      final response = await _apiHelper.postApi(Constants.addFileUrl, formData);
      ApiResponse.getResponse(response);
      generateImg.value = response.body['files']
          .toString()
          .replaceAll('[', '')
          .replaceAll(']', '');
      if (generateImg.value.isNotEmpty) {
        if (Storage.getValue(Constants.role) == Roles.pro.name) {
          sendingFileProEvent();
        } else {}
      }
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      update();
    }
  }

  /// CLEANUP LISTENERS
  @override
  void onClose() {
    socket.off(SocketListenerKeys.createRoomListener);
    socket.off(SocketListenerKeys.joinRoomListener);
    socket.off(SocketListenerKeys.sendMessageListener);
    socket.off(SocketListenerKeys.recentChatRequestListener);
    socket.off(SocketListenerKeys.acceptRoomListener);
    socket.off(SocketListenerKeys.leaveRoomListner);
    socket.off(SocketListenerKeys.unreadMessageCountListener);
    super.onClose();
  }
}
