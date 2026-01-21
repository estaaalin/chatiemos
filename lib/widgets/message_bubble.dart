import 'package:flutter/material.dart';
import '../config/constants.dart';
import '../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool isOwn;

  const MessageBubble({Key? key, required this.message, this.isOwn = false})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingSmall),
      child: Row(
        mainAxisAlignment: isOwn
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isOwn)
            Padding(
              padding: const EdgeInsets.only(right: AppDimensions.paddingSmall),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Color(AppColors.primaryColor),
                child: Text(
                  message.senderName?.isNotEmpty == true
                      ? message.senderName![0].toUpperCase()
                      : message.userId[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          Flexible(
            child: Column(
              crossAxisAlignment: isOwn
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMedium,
                    vertical: AppDimensions.paddingSmall,
                  ),
                  decoration: BoxDecoration(
                    color: isOwn
                        ? Color(AppColors.primaryColor)
                        : Color(AppColors.dividerColor),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(
                        AppDimensions.borderRadiusMedium,
                      ),
                      topRight: const Radius.circular(
                        AppDimensions.borderRadiusMedium,
                      ),
                      bottomLeft: Radius.circular(
                        isOwn ? AppDimensions.borderRadiusMedium : 0,
                      ),
                      bottomRight: Radius.circular(
                        isOwn ? 0 : AppDimensions.borderRadiusMedium,
                      ),
                    ),
                  ),
                  child: Text(
                    message.message,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isOwn
                          ? Colors.white
                          : Color(AppColors.textPrimary),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppDimensions.paddingSmall,
                    left: AppDimensions.paddingSmall,
                    right: AppDimensions.paddingSmall,
                  ),
                  child: Text(
                    _formatTime(message.timestamp),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Color(AppColors.textTertiary),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isOwn)
            Padding(
              padding: const EdgeInsets.only(left: AppDimensions.paddingSmall),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Color(AppColors.secondaryColor),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
