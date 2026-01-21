import 'package:flutter/material.dart';
import '../config/constants.dart';

class MessageInput extends StatefulWidget {
  final Function(String) onSendMessage;
  final VoidCallback onTyping;
  final VoidCallback onStopTyping;

  const MessageInput({
    Key? key,
    required this.onSendMessage,
    required this.onTyping,
    required this.onStopTyping,
  }) : super(key: key);

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  late TextEditingController _messageController;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _onTextChanged(String text) {
    if (text.isNotEmpty && !_isTyping) {
      _isTyping = true;
      widget.onTyping();
    } else if (text.isEmpty && _isTyping) {
      _isTyping = false;
      widget.onStopTyping();
    }
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isNotEmpty) {
      widget.onSendMessage(message);
      _messageController.clear();
      _isTyping = false;
      widget.onStopTyping();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: Color(AppColors.surfaceColor),
        border: Border(
          top: BorderSide(color: Color(AppColors.borderColor), width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              onChanged: _onTextChanged,
              decoration: InputDecoration(
                hintText: AppStrings.typeMessage,
                hintStyle: TextStyle(color: Color(AppColors.textSecondary)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadiusLarge,
                  ),
                  borderSide: BorderSide(color: Color(AppColors.borderColor)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadiusLarge,
                  ),
                  borderSide: BorderSide(color: Color(AppColors.borderColor)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadiusLarge,
                  ),
                  borderSide: BorderSide(
                    color: Color(AppColors.primaryColor),
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMedium,
                  vertical: AppDimensions.paddingSmall,
                ),
              ),
              maxLines: null,
              minLines: 1,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: AppDimensions.paddingSmall),
          FloatingActionButton(
            onPressed: _sendMessage,
            backgroundColor: Color(AppColors.primaryColor),
            elevation: 2,
            mini: true,
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
