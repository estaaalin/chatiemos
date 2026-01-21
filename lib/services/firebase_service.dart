import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  Future<void> initialize() async {
    await Firebase.initializeApp();
    print('✅ Firebase inicializado correctamente');
  }

  // Obtener mensajes de una sala (Realtime Database)
  Stream<List<Map<String, dynamic>>> getMessages(String roomId) {
    return _db
        .child('rooms/$roomId/messages')
        .orderByChild('timestamp')
        .onValue
        .map((event) {
          final data = event.snapshot.value;
          if (data == null) return <Map<String, dynamic>>[];
          final map = Map<String, dynamic>.from(data as Map);
          final list = map.entries.map((e) {
            final value = Map<String, dynamic>.from(e.value);
            value['key'] = e.key;
            return value;
          }).toList();
          list.sort(
            (a, b) => (a['timestamp'] ?? 0).compareTo(b['timestamp'] ?? 0),
          );
          return list;
        });
  }

  // Enviar mensaje a una sala (Realtime Database)
  Future<void> sendMessage(
    String roomId,
    String userId,
    String message, {
    String? senderName,
  }) async {
    await _db.child('rooms/$roomId/messages').push().set({
      'userId': userId,
      'message': message,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'createdAt': DateTime.now().toIso8601String(),
      if (senderName != null) 'senderName': senderName,
    });
  }
}
