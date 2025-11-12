/// 알림 타입
enum NotificationType {
  job, // 작업
  inspection, // 검수
  payment, // 정산
  system, // 시스템
}

/// 알림 모델
/// Wireframe 단계: 기본 정보만 포함
class AppNotification {
  final String id;
  final String title;
  final String content;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;

  /// 관련 ID (선택사항)
  /// 작업 알림이면 jobId, 채팅 알림이면 chatRoomId 등
  final String? relatedId;

  const AppNotification({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.relatedId,
  });

  /// 타입별 라벨 (한글)
  String get typeLabel {
    switch (type) {
      case NotificationType.job:
        return '작업';
      case NotificationType.inspection:
        return '검수';
      case NotificationType.payment:
        return '정산';
      case NotificationType.system:
        return '시스템';
    }
  }

  /// 읽음 처리된 알림 복사본 생성
  AppNotification markAsRead() {
    return AppNotification(
      id: id,
      title: title,
      content: content,
      type: type,
      timestamp: timestamp,
      isRead: true,
      relatedId: relatedId,
    );
  }

  /// 미읽음 처리된 알림 복사본 생성
  AppNotification markAsUnread() {
    return AppNotification(
      id: id,
      title: title,
      content: content,
      type: type,
      timestamp: timestamp,
      isRead: false,
      relatedId: relatedId,
    );
  }
}
