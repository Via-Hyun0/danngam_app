import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/shared/models/message.dart';

class MessageBubbleWidget extends StatelessWidget {
  final Message message;
  final bool isMyMessage;

  const MessageBubbleWidget({
    super.key,
    required this.message,
    required this.isMyMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment:
            isMyMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMyMessage) ...[
            _buildTimestamp(),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              decoration: BoxDecoration(
                color: isMyMessage ? Colors.grey[800] : Colors.grey[300],
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Text(
                message.text ?? '',
                style: TextStyle(
                  color: isMyMessage ? Colors.white : Colors.black,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (isMyMessage) ...[
            const SizedBox(width: 8),
            _buildTimestamp(),
          ],
        ],
      ),
    );
  }

  Widget _buildTimestamp() {
    final timeString = DateFormat('HH:mm').format(message.createdAt);
    return Text(
      timeString,
      style: TextStyle(
        fontSize: 11,
        color: Colors.grey[600],
      ),
    );
  }
}
