import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/notification.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';

/// 알림 목록 화면
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late List<AppNotification> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = DummyData.getSortedNotifications();
  }

  void _markAsRead(String notificationId) {
    setState(() {
      _notifications = _notifications.map((noti) {
        if (noti.id == notificationId && !noti.isRead) {
          return noti.markAsRead();
        }
        return noti;
      }).toList();
    });
  }

  void _markAllAsRead() {
    setState(() {
      _notifications = _notifications.map((noti) {
        if (!noti.isRead) {
          return noti.markAsRead();
        }
        return noti;
      }).toList();
    });
  }

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.job:
        return Icons.work_outline;
      case NotificationType.inspection:
        return Icons.check_circle_outline;
      case NotificationType.payment:
        return Icons.payments_outlined;
      case NotificationType.system:
        return Icons.info_outline;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일 전';
    } else {
      return DateFormat('yyyy.MM.dd').format(timestamp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        title: const Text(
          '알림',
          style: TextStyle(
            color: AppTheme.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                '전체읽음',
                style: TextStyle(
                  color: AppTheme.grey700,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // 헤더 정보
          if (unreadCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppTheme.grey200, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.grey900,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '읽지 않음 $unreadCount',
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // 알림 리스트
          Expanded(
            child: _notifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.notifications_none,
                          size: 64,
                          color: AppTheme.grey400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '알림이 없습니다',
                          style: TextStyle(
                            color: AppTheme.grey600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _notifications.length,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      color: AppTheme.grey200,
                    ),
                    itemBuilder: (context, index) {
                      final notification = _notifications[index];
                      return _NotificationItem(
                        notification: notification,
                        onTap: () => _markAsRead(notification.id),
                        formatTimestamp: _formatTimestamp,
                        getIcon: _getIconForType,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// 알림 아이템 위젯
class _NotificationItem extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;
  final String Function(DateTime) formatTimestamp;
  final IconData Function(NotificationType) getIcon;

  const _NotificationItem({
    required this.notification,
    required this.onTap,
    required this.formatTimestamp,
    required this.getIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: notification.isRead ? AppTheme.white : AppTheme.grey100,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 타입별 아이콘
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: notification.isRead ? AppTheme.grey200 : AppTheme.grey300,
                shape: BoxShape.circle,
              ),
              child: Icon(
                getIcon(notification.type),
                size: 20,
                color: notification.isRead ? AppTheme.grey600 : AppTheme.grey900,
              ),
            ),
            const SizedBox(width: 12),

            // 알림 내용
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 타입 라벨
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      notification.typeLabel,
                      style: TextStyle(
                        color: AppTheme.grey700,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),

                  // 제목
                  Text(
                    notification.title,
                    style: TextStyle(
                      color: AppTheme.black,
                      fontSize: 15,
                      fontWeight:
                          notification.isRead ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // 내용
                  Text(
                    notification.content,
                    style: TextStyle(
                      color: AppTheme.grey700,
                      fontSize: 13,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  // 시간
                  Text(
                    formatTimestamp(notification.timestamp),
                    style: TextStyle(
                      color: AppTheme.grey500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // 읽지 않음 표시
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(left: 8, top: 6),
                decoration: BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
