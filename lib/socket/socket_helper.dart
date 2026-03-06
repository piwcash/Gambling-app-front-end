import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:socket_io_client/socket_io_client.dart' as Io;

class SocketHelper {
  SocketHelper._internal();

  static final SocketHelper _singleton = SocketHelper._internal();
  factory SocketHelper() => _singleton;

  bool isSocketConnected = false;
  bool isUserConnected = false;
  Io.Socket? _socket; // make it nullable

  /// Initialize socket (call this before using getSocket)
  Future<void> initSocket() async {
    if (_socket != null) return;

    _socket = Io.io(
      Constants.socketUrl,
      Io.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .enableForceNewConnection()
          .enableReconnection()
          .build(),
    );

    _initListener();
  }

  void _initListener() {
    _socket?.onConnect((_) {
      isSocketConnected = true;
      printLog('SOCKET CONNECTED ✅');
    });

    _socket?.onConnectError((data) {
      isSocketConnected = false;
      printLog('❌ SOCKET CONNECTION ERROR: $data');
      // auto reconnection is enabled, no need to call connect manually
    });

    _socket?.onDisconnect((data) {
      isSocketConnected = false;
      printLog('🚫 SOCKET DISCONNECTED: $data');
    });

    _socket?.onError((data) {
      printLog('❌ SOCKET ERROR: $data');
    });
  }

  /// Safely get the socket instance
  Io.Socket getSocket() {
    if (_socket == null) {
      throw Exception(
        "Socket not initialized. Call await SocketHelper().initSocket() first.",
      );
    }
    return _socket!;
  }

  /// Check and reconnect if needed
  void checkConnection() {
    if (!isSocketConnected) {
      _socket?.connect();
    }
  }

  /// 🔴 Disconnect socket (CALL THIS ON LOGOUT)
  void disconnectSocket() {
    if (_socket != null) {
      printLog("🔌 Disconnecting socket...");

      _socket!.clearListeners();
      _socket!.disconnect();
      _socket!.dispose();

      _socket = null;
      isSocketConnected = false;

      printLog("❌ Socket disconnected");
    }
  }
}

/// Socket emitter event keys
class SocketEmitterKeys {
  static const String createRoomEvent = 'createRoom';
  static const String joinRoomEvent = 'joinRoom';
  static const String sendMessageEvent = 'sendMessage';
  static const String recentChatListEvent = 'recentChat';
  static const String recentChatRequestListEvent = 'recentChatRequests';
  static const String acceptRoomtEvent = 'acceptRoomRequest';
  static const String leaveRoomEvent = 'leaveRoom';
}

/// Socket listener event keys
class SocketListenerKeys {
  static const String createRoomListener = 'createRoomListener';
  static const String joinRoomListener = 'joinRoomListener';
  static const String sendMessageListener = 'sendMessageListener';
  static const String recentChatListener = 'recentChatListener';
  static const String recentChatRequestListener = 'recentChatRequestsListener';
  static const String acceptRoomListener = 'acceptRoomRequestListener';
  static const String leaveRoomListner = 'leaveRoomListener';
}
