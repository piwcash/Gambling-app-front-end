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

class ProChatController extends GetxController
    implements CameraOnCompleteListener {
  final ApiHelper _apiHelper = ApiHelper.to;
  final socket = SocketHelper().getSocket();

  String? roomID;
  String? receiverID;
  String? senderIDs;

  List<Chat> chatList = [];
  TextEditingController messageController = TextEditingController();
  FocusNode messageFocusNode = FocusNode();
  TextEditingController chatSearchText = TextEditingController();
  final Map<String, String> _localSentImagePaths = {};

  late CameraHelper cameraHelper;
  RoomChatModel? roomChatModel;
  RecentChatModel? recentChatModel;
  RecentChatRequestModel? recentChatRequestModel;

  RxString generateImg = "".obs;
  String? pendingImagePath;
  bool isSendingImage = false;
  bool isLoadChatList = true;
  bool isLoadRecentChat = true;
  bool isLoadChatRequestList = true;
  Timer? _searchDebounce;
  String searchQuery = "";
  final Map<String, Chat> _latestMessagesByRoom = {};

  Map<String, dynamic>? _mapFromSocket(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return null;
  }

  Chat? _chatFromSocketPayload(dynamic payload) {
    final payloadMap = _mapFromSocket(payload);
    if (payloadMap == null) return null;
    return Chat.fromJson(payloadMap);
  }

  String? _otherParticipantID(String? firstID, String? secondID) {
    final currentUserID = UserStorage.getUser()?.data?.id?.toString();
    if (firstID != null && firstID.isNotEmpty && firstID != currentUserID) {
      return firstID;
    }
    if (secondID != null && secondID.isNotEmpty && secondID != currentUserID) {
      return secondID;
    }
    return null;
  }

  void _updateRecentChatFromMessage(Chat message, {required bool isRead}) {
    final messageRoomID = message.roomID?.toString();
    final cachedMessage = _latestMessagesByRoom[messageRoomID];
    if (messageRoomID != null &&
        messageRoomID.isNotEmpty &&
        _isChatMessageNewer(message, cachedMessage)) {
      _latestMessagesByRoom[messageRoomID] = message;
    }

    final chats = recentChatModel?.data;
    if (chats == null || chats.isEmpty) return;

    final index = chats.indexWhere(
      (chat) => chat.roomID?.toString() == message.roomID?.toString(),
    );
    if (index == -1) return;

    final chat = chats.removeAt(index);
    final isSameMessage = chat.messageID?.toString() == message.id?.toString();
    chat.message = message.message;
    chat.messageType = message.messageType;
    chat.messageID = message.id;
    chat.createdAt = message.createdAt;
    chat.updatedAt = message.updatedAt;
    chat.readStatus = isRead ? 1 : 0;
    if (isRead) {
      chat.unreadCount = 0;
    } else if (isSameMessage) {
      chat.unreadCount = chat.unreadCount ?? 1;
    } else {
      final currentUnread =
          int.tryParse(chat.unreadCount?.toString() ?? "") ?? 0;
      chat.unreadCount = currentUnread + 1;
    }
    chats.insert(0, chat);
  }

  int _intValue(dynamic value) {
    return int.tryParse(value?.toString() ?? "") ?? 0;
  }

  DateTime? _dateValue(dynamic value) {
    final stringValue = value?.toString().trim();
    if (stringValue == null || stringValue.isEmpty || stringValue == "null") {
      return null;
    }
    final hasTimezone = RegExp(r'(Z|[+-]\d{2}:?\d{2})$').hasMatch(stringValue);
    final parseValue = hasTimezone
        ? stringValue
        : '${stringValue.replaceFirst(' ', 'T')}Z';
    return DateTime.tryParse(parseValue);
  }

  bool _isChatMessageNewer(Chat socketMessage, Chat? currentMessage) {
    if (currentMessage == null) return true;

    final socketID = _intValue(socketMessage.id);
    final recentID = _intValue(currentMessage.id);
    if (socketID != 0 && recentID != 0) return socketID > recentID;

    final socketDate = _dateValue(socketMessage.updatedAt);
    if (socketDate == null) return false;
    final recentDate = _dateValue(currentMessage.updatedAt);
    if (recentDate == null) return true;
    return socketDate.isAfter(recentDate);
  }

  bool _isSocketMessageNewerThanRecent(Chat socketMessage, dynamic recentChat) {
    final socketID = _intValue(socketMessage.id);
    final recentID = _intValue(recentChat.messageID);
    if (socketID != 0 && recentID != 0) return socketID >= recentID;

    final socketDate = _dateValue(socketMessage.updatedAt);
    if (socketDate == null) return false;
    final recentDate = _dateValue(recentChat.updatedAt);
    if (recentDate == null) return true;
    return socketDate.isAfter(recentDate);
  }

  void _mergeLatestSocketMessagesIntoRecentChat() {
    final chats = recentChatModel?.data;
    if (chats == null || chats.isEmpty || _latestMessagesByRoom.isEmpty) return;

    for (final socketMessage in _latestMessagesByRoom.values) {
      final index = chats.indexWhere(
        (chat) => chat.roomID?.toString() == socketMessage.roomID?.toString(),
      );
      if (index == -1) continue;

      final chat = chats[index];
      if (!_isSocketMessageNewerThanRecent(socketMessage, chat)) continue;

      chats.removeAt(index);
      chat.message = socketMessage.message;
      chat.messageType = socketMessage.messageType;
      chat.messageID = socketMessage.id;
      chat.createdAt = socketMessage.createdAt;
      chat.updatedAt = socketMessage.updatedAt;
      final isRead =
          _isIncomingMessageInCurrentRoom(socketMessage) ||
          _isSentByCurrentUser(socketMessage);
      chat.readStatus = isRead ? 1 : 0;
      if (isRead) {
        chat.unreadCount = 0;
      } else {
        final unreadCount = _intValue(chat.unreadCount);
        chat.unreadCount = unreadCount == 0 ? 1 : unreadCount;
      }
      chats.insert(0, chat);
    }
  }

  bool _isCurrentRoomMessage(Chat message) {
    return roomID != null && message.roomID?.toString() == roomID?.toString();
  }

  bool _isIncomingMessageInCurrentRoom(Chat message) {
    final currentUserID = UserStorage.getUser()?.data?.id?.toString();
    return _isCurrentRoomMessage(message) &&
        message.senderID?.toString() != currentUserID;
  }

  bool _isSentByCurrentUser(Chat message) {
    return message.senderID?.toString() ==
        UserStorage.getUser()?.data?.id?.toString();
  }

  String? _socketUserID(dynamic data) {
    final response = _mapFromSocket(data);
    final nestedData = _mapFromSocket(response?['data']);
    return (nestedData?['userID'] ??
            nestedData?['userId'] ??
            nestedData?['id'] ??
            response?['userID'] ??
            response?['userId'] ??
            response?['id'])
        ?.toString();
  }

  void _clearActiveRoom() {
    roomID = null;
    roomChatModel = null;
    chatList.clear();
    messageController.clear();
  }

  void _keepMessageInputFocused() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!messageFocusNode.hasFocus) {
        messageFocusNode.requestFocus();
      }
    });
  }

  String? localImagePathForFile(String? fileName) {
    if (fileName == null || fileName.isEmpty) return null;
    return _localSentImagePaths[fileName];
  }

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
    pendingImagePath = file;
    isSendingImage = true;
    update();
    uploadFile(file);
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
    _keepMessageInputFocused();
  }

  Future<void> sendMessageEventPro({
    String? receiverID,
    String? senderID,
  }) async {
    if (roomID == null) return;
    final targetReceiverID = _otherParticipantID(receiverID, senderID);
    if (targetReceiverID == null) return;
    printLog("receiverid __>$receiverID");
    printLog("senderid -->${UserStorage.getUser()?.data?.id}");
    printLog("sender -->$senderID");
    socket.emit(SocketEmitterKeys.sendMessageEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": targetReceiverID,
      "message": messageController.text.trim(),
      "messageType": "text",
    });
    _keepMessageInputFocused();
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
    final activeRoomID = roomID;
    if (activeRoomID == null) return;
    socket.emit(SocketEmitterKeys.leaveRoomEvent, {
      "userID": UserStorage.getUser()?.data?.id,
      "roomID": activeRoomID,
    });
    _clearActiveRoom();
    refreshChatOverview(includeRequests: true);
    update();
  }

  void closeActiveChatLocally() {
    _clearActiveRoom();
    refreshChatOverview(includeRequests: true);
    update();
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
    final targetReceiverID = _otherParticipantID(receiverID, senderIDs);
    if (targetReceiverID == null) {
      isSendingImage = false;
      pendingImagePath = null;
      update();
      return;
    }
    socket.emit(SocketEmitterKeys.sendingFileEvent, {
      "roomID": roomID,
      "senderID": UserStorage.getUser()?.data?.id,
      "receiverID": targetReceiverID,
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
      final response = _mapFromSocket(data);
      final room = _mapFromSocket(response?['data']);
      final createdRoomID = room?['roomID']?.toString();
      if (createdRoomID != null && createdRoomID.isNotEmpty) {
        roomID = createdRoomID;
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
        final response = _mapFromSocket(data);
        final newMessage = _chatFromSocketPayload(response?["data"]);
        if (newMessage == null) {
          printLog("Message Listener ignored invalid payload: $data");
          return;
        }
        final isCurrentRoomMessage = _isCurrentRoomMessage(newMessage);
        bool exists = chatList.any((element) => element.id == newMessage.id);
        if (isCurrentRoomMessage && !exists) {
          chatList.insert(0, newMessage);
        }
        final shouldMarkRead = _isIncomingMessageInCurrentRoom(newMessage);
        final isSentByMe = _isSentByCurrentUser(newMessage);
        _updateRecentChatFromMessage(
          newMessage,
          isRead: shouldMarkRead || isSentByMe,
        );
        if (shouldMarkRead) {
          readMessageEvent();
        }
        if (isCurrentRoomMessage && isSentByMe) {
          messageController.clear();
          _keepMessageInputFocused();
        }
        if (!shouldMarkRead) {
          refreshChatOverview();
        }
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
        final response = _mapFromSocket(data);
        if (response == null) {
          printLog("RecentChat parse error: invalid payload");
          return;
        }
        recentChatModel = RecentChatModel.fromJson(response);
        _mergeLatestSocketMessagesIntoRecentChat();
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
        final response = _mapFromSocket(data);
        if (response == null) {
          printLog("Request parse error: invalid payload");
          return;
        }
        recentChatRequestModel = RecentChatRequestModel.fromJson(response);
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
      refreshChatOverview();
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
      final eventUserID = _socketUserID(data);
      final currentUserID = UserStorage.getUser()?.data?.id?.toString();
      if (eventUserID == currentUserID) {
        _clearActiveRoom();
        refreshChatOverview(includeRequests: true);
        update();
      }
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
        final response = _mapFromSocket(data);
        final newMessage = _chatFromSocketPayload(response?["data"]);
        if (newMessage == null) {
          printLog("File Listener ignored invalid payload: $data");
          return;
        }
        final isCurrentRoomMessage = _isCurrentRoomMessage(newMessage);
        bool exists = chatList.any((element) => element.id == newMessage.id);
        if (isCurrentRoomMessage && !exists) {
          chatList.insert(0, newMessage);
        }
        final shouldMarkRead = _isIncomingMessageInCurrentRoom(newMessage);
        final isSentByMe = _isSentByCurrentUser(newMessage);
        if (isSentByMe) {
          isSendingImage = false;
          pendingImagePath = null;
        }
        _updateRecentChatFromMessage(
          newMessage,
          isRead: shouldMarkRead || isSentByMe,
        );
        if (shouldMarkRead) {
          readMessageEvent();
        } else {
          refreshChatOverview();
        }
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
        _localSentImagePaths[generateImg.value] = imagePath;
        sendingFileProEvent();
      } else {
        isSendingImage = false;
        pendingImagePath = null;
      }
    } on ApiError catch (e) {
      isSendingImage = false;
      pendingImagePath = null;
      Get.snackbar("Error", e.message);
    } catch (e) {
      isSendingImage = false;
      pendingImagePath = null;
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
    messageFocusNode.dispose();
    super.onClose();
  }
}
