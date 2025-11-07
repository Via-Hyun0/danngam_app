import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:intl/intl.dart';

class MessageBubbleWidget extends StatelessWidget {
  final Message message;

  const MessageBubbleWidget({
    super.key,
    required this.message,
  });

  /// 시간 포맷팅 (HH:mm)
  String _formatTime(DateTime timestamp) {
    return DateFormat('HH:mm').format(timestamp);
  }

  @override
  Widget build(BuildContext context) {
    // 시스템 메시지는 중앙 정렬
    if (message.type == MessageType.system) {
      return _buildSystemMessage();
    }

    // 일반 메시지는 isMine에 따라 좌/우 정렬
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment:
            message.isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isMine) ...[
            // 상대방 메시지: 시간이 우측
            _buildMessageBubble(),
            const SizedBox(width: 4),
            _buildTimeText(),
          ] else ...[
            // 내 메시지: 시간이 좌측
            _buildTimeText(),
            const SizedBox(width: 4),
            _buildMessageBubble(),
          ],
        ],
      ),
    );
  }

  /// 메시지 말풍선
  Widget _buildMessageBubble() {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: message.isMine ? AppTheme.grey800 : AppTheme.grey200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message.content,
          style: TextStyle(
            fontSize: 14,
            color: message.isMine ? AppTheme.white : AppTheme.grey900,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  /// 시간 텍스트
  Widget _buildTimeText() {
    return Text(
      _formatTime(message.timestamp),
      style: TextStyle(
        fontSize: 11,
        color: AppTheme.grey500,
      ),
    );
  }

  /// 시스템 메시지 (중앙 정렬)
  Widget _buildSystemMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.grey200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            message.content,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.grey700,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
