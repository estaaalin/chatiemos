import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../config/constants.dart';
import '../models/message_model.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();

  late IO.Socket _socket;
  String _currentRoomId = '';
  String _userId = '';

  // Getters
  IO.Socket get socket => _socket;
  String get currentRoomId => _currentRoomId;
  bool get isConnected => _socket.connected;

  // Callbacks
  final List<void Function(MessageModel)> _messageListeners = [];
  final List<void Function(String)> _typingListeners = [];
  final List<void Function()> _connectionListeners = [];
  final List<void Function()> _disconnectionListeners = [];

  SocketService._internal();

  factory SocketService() {
    return _instance;
  }

  // Inicializar conexión
  Future<void> connect(String userId) async {
    _userId = userId;

    _socket = IO.io(
      Constants.socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .build(),
    );

    _setupSocketListeners();
  }

  // Configurar listeners
  void _setupSocketListeners() {
    _socket.on('connect', (_) {
      print('✅ Socket conectado: ${_socket.id}');
      _notifyConnectionListeners();
    });

    _socket.on(Constants.socketReceiveMessage, (data) {
      print('📩 Mensaje recibido: $data');
      final message = MessageModel.fromJson(data as Map<String, dynamic>);
      _notifyMessageListeners(message);
    });

    _socket.on(Constants.socketUserTyping, (data) {
      print('✍️ Usuario escribiendo: $data');
      _notifyTypingListeners(data['userId'] as String? ?? '');
    });

    _socket.on(Constants.socketUserStopTyping, (data) {
      print('⏹️ Usuario dejó de escribir: $data');
    });

    _socket.on('disconnect', (_) {
      print('❌ Socket desconectado');
      _notifyDisconnectionListeners();
    });

    _socket.on('error', (error) {
      print('❌ Error en socket: $error');
    });
  }

  // Unirse a una sala
  void joinRoom(String roomId) {
    _currentRoomId = roomId;
    _socket.emit(Constants.socketJoinRoom, {
      'roomId': roomId,
      'userId': _userId,
    });
    print('👤 Uniéndose a sala: $roomId');
  }

  // Enviar mensaje
  void sendMessage(String message) {
    if (_currentRoomId.isEmpty) {
      print('❌ No hay sala seleccionada');
      return;
    }

    final data = {
      'roomId': _currentRoomId,
      'userId': _userId,
      'message': message,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };

    _socket.emit(Constants.socketSendMessage, data);
    print('📤 Mensaje enviado: $message');
  }

  // Indicador de escritura
  void emitTyping() {
    if (_currentRoomId.isNotEmpty) {
      _socket.emit(Constants.socketTyping, {
        'roomId': _currentRoomId,
        'userId': _userId,
      });
    }
  }

  void emitStopTyping() {
    if (_currentRoomId.isNotEmpty) {
      _socket.emit(Constants.socketStopTyping, {
        'roomId': _currentRoomId,
        'userId': _userId,
      });
    }
  }

  // Listeners
  void addMessageListener(void Function(MessageModel) callback) {
    _messageListeners.add(callback);
  }

  void addTypingListener(void Function(String) callback) {
    _typingListeners.add(callback);
  }

  void addConnectionListener(void Function() callback) {
    _connectionListeners.add(callback);
  }

  void addDisconnectionListener(void Function() callback) {
    _disconnectionListeners.add(callback);
  }

  void removeMessageListener(void Function(MessageModel) callback) {
    _messageListeners.remove(callback);
  }

  void _notifyMessageListeners(MessageModel message) {
    for (var listener in _messageListeners) {
      listener(message);
    }
  }

  void _notifyTypingListeners(String userId) {
    for (var listener in _typingListeners) {
      listener(userId);
    }
  }

  void _notifyConnectionListeners() {
    for (var listener in _connectionListeners) {
      listener();
    }
  }

  void _notifyDisconnectionListeners() {
    for (var listener in _disconnectionListeners) {
      listener();
    }
  }

  // Desconectar
  void disconnect() {
    _socket.disconnect();
    _socket.dispose();
  }

  // Reconectar
  void reconnect() {
    _socket.connect();
  }
}
