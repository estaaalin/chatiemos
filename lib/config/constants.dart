// Constantes, URLs y configuración general
class Constants {
  // URLs del servidor
  static const String socketUrl = 'http://192.168.1.100:3000';
  // Para pruebas en dispositivo real, usa: 'http://TU_IP_LOCAL:3000'
  // Ejemplo: 'http://192.168.1.100:3000'

  static const String apiBaseUrl = '$socketUrl/api';

  // Rutas API
  static const String getRoomsEndpoint = '/api/rooms';
  static const String getMessagesEndpoint = '/api/messages';

  // Socket events
  static const String socketJoinRoom = 'join-room';
  static const String socketSendMessage = 'send-message';
  static const String socketReceiveMessage = 'receive-message';
  static const String socketTyping = 'typing';
  static const String socketStopTyping = 'stop-typing';
  static const String socketUserTyping = 'user-typing';
  static const String socketUserStopTyping = 'user-stop-typing';
  static const String socketUserJoined = 'user-joined';
  static const String socketUserDisconnected = 'user-disconnected';

  // Duraciones
  static const Duration socketTimeout = Duration(seconds: 10);
  static const Duration reconnectInterval = Duration(seconds: 5);
  static const Duration typingIndicatorDuration = Duration(seconds: 3);
}

// Colores
class AppColors {
  static const int primaryColor = 0xFF6366F1;
  static const int secondaryColor = 0xFF8B5CF6;
  static const int accentColor = 0xFF06B6D4;

  static const int backgroundColor = 0xFFF8FAFC;
  static const int surfaceColor = 0xFFFFFFFF;
  static const int errorColor = 0xFFEF4444;
  static const int successColor = 0xFF10B981;

  static const int textPrimary = 0xFF1E293B;
  static const int textSecondary = 0xFF64748B;
  static const int textTertiary = 0xFFCBD5E1;

  static const int borderColor = 0xFFE2E8F0;
  static const int dividerColor = 0xFFF1F5F9;

  // Gradientes
  static const List<int> primaryGradient = [primaryColor, secondaryColor];
}

// Dimensiones
class AppDimensions {
  // Padding y Margin
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 24.0;

  // Tamaños de iconos
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;

  // Altos de botones
  static const double buttonHeight = 48.0;
  static const double inputHeight = 56.0;
}

// Textos
class AppStrings {
  static const String appName = 'Chat Real';
  static const String appVersion = 'v1.0.0';

  // Pantalla de chat
  static const String chatTitle = 'Chat';
  static const String noMessagesYet = 'Sin mensajes aún';
  static const String startConversation = 'Inicia una conversación';
  static const String typeMessage = 'Escribe un mensaje...';
  static const String sendMessage = 'Enviar';

  // Estados
  static const String connecting = 'Conectando...';
  static const String connected = 'Conectado';
  static const String disconnected = 'Desconectado';
  static const String typingIndicator = 'está escribiendo...';

  // Errores
  static const String errorConnectionFailed = 'Error de conexión';
  static const String errorLoadingMessages = 'Error al cargar mensajes';
  static const String errorSendingMessage = 'Error al enviar el mensaje';
  static const String tryAgain = 'Reintentar';
}
