class MessageModel {
  final String id;
  final String userId;
  final String message;
  final DateTime timestamp;
  final String? senderName;
  final String? senderImage;

  MessageModel({
    required this.id,
    required this.userId,
    required this.message,
    required this.timestamp,
    this.senderName,
    this.senderImage,
  });

  // Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'senderName': senderName,
      'senderImage': senderImage,
    };
  }

  // Crear desde JSON
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    // Para Realtime Database, el id puede venir como 'key' en el JSON
    return MessageModel(
      id: json['id'] as String? ?? json['key'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      message: json['message'] as String? ?? '',
      timestamp: _parseTimestamp(json['timestamp']),
      senderName: json['senderName'] as String?,
      senderImage: json['senderImage'] as String?,
    );
  }

  static DateTime _parseTimestamp(dynamic timestamp) {
    if (timestamp is DateTime) {
      return timestamp;
    } else if (timestamp is String) {
      return DateTime.tryParse(timestamp) ?? DateTime.now();
    } else if (timestamp is int) {
      return DateTime.fromMillisecondsSinceEpoch(timestamp);
    }
    return DateTime.now();
  }

  @override
  String toString() =>
      'MessageModel(id: $id, userId: $userId, message: $message)';
}

class RoomModel {
  final String id;
  final String roomName;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;

  RoomModel({
    required this.id,
    required this.roomName,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as String? ?? '',
      roomName: json['roomName'] as String? ?? '',
      description: json['description'] as String?,
      createdAt: _parseTimestampRoom(json['createdAt']) ?? DateTime.now(),
      updatedAt: _parseTimestampRoom(json['updatedAt']) ?? DateTime.now(),
    );
  }

  static DateTime? _parseTimestampRoom(dynamic timestamp) {
    if (timestamp is DateTime) {
      return timestamp;
    } else if (timestamp is String) {
      return DateTime.tryParse(timestamp);
    } else if (timestamp is int) {
      return DateTime.fromMillisecondsSinceEpoch(timestamp);
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'roomName': roomName,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
