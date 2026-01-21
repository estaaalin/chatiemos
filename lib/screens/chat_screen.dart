import 'package:flutter/material.dart';
import '../config/constants.dart';
import '../models/message_model.dart';
import '../services/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  final String roomId;
  final String roomName;

  const ChatScreen({Key? key, required this.roomId, required this.roomName})
    : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  String? _userId;
  String? _userName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Obtener el userId y nombre desde el usuario autenticado
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _userId = user.uid;
      _userName = user.displayName ?? user.email?.split('@').first ?? 'Usuario';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.roomName),
        elevation: 0,
        backgroundColor: Color(AppColors.primaryColor),
      ),
      body: Column(
        children: [
          // Lista de mensajes en tiempo real desde Firebase
          Expanded(
            child: StreamBuilder<List<Map<String, dynamic>>>(
              stream: FirebaseService().getMessages(widget.roomId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final data = snapshot.data ?? [];
                if (data.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Color(AppColors.textSecondary),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.noMessagesYet,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: Color(AppColors.textSecondary)),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.startConversation,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Color(AppColors.textTertiary)),
                        ),
                      ],
                    ),
                  );
                }
                final messages = data
                    .map((json) => MessageModel.fromJson(json))
                    .toList();
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return MessageBubble(
                      message: message,
                      isOwn: _userId != null && message.userId == _userId,
                    );
                  },
                );
              },
            ),
          ),
          // Input de mensaje
          MessageInput(
            onSendMessage: (message) async {
              final userId = _userId ?? 'user';
              final userName = _userName ?? 'Usuario';
              await FirebaseService().sendMessage(
                widget.roomId,
                userId,
                message,
                senderName: userName,
              );
            },
            onTyping: () {},
            onStopTyping: () {},
          ),
        ],
      ),
    );
  }
}
