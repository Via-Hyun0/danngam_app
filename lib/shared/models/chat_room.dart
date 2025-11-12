/// ChatRoom (채팅방)
/// 예약 기반 1:1 채팅
class ChatRoom {
  final String id;
  final String? reservationId; // 예약 ID (nullable: 예약 전에도 문의 가능)
  final String serviceId; // 서비스 ID
  final String clientId; // 의뢰자 User ID
  final String providerId; // 사업자 User ID
  final String clientName; // 의뢰자 이름
  final String providerName; // 사업자 이름
  final String lastMessage; // 마지막 메시지
  final DateTime lastMessageTime; // 마지막 메시지 시각
  final int unreadCount; // 읽지 않은 메시지 수
  final ChatRoomStatus status; // 채팅방 상태

  const ChatRoom({
    required this.id,
    this.reservationId,
    required this.serviceId,
    required this.clientId,
    required this.providerId,
    required this.clientName,
    required this.providerName,
    this.lastMessage = '',
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.status = ChatRoomStatus.active,
  });

  ChatRoom copyWith({
    String? id,
    String? reservationId,
    String? serviceId,
    String? clientId,
    String? providerId,
    String? clientName,
    String? providerName,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
    ChatRoomStatus? status,
  }) {
    return ChatRoom(
      id: id ?? this.id,
      reservationId: reservationId ?? this.reservationId,
      serviceId: serviceId ?? this.serviceId,
      clientId: clientId ?? this.clientId,
      providerId: providerId ?? this.providerId,
      clientName: clientName ?? this.clientName,
      providerName: providerName ?? this.providerName,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      status: status ?? this.status,
    );
  }
}

/// ChatRoomStatus (채팅방 상태)
enum ChatRoomStatus {
  active, // 활성 (대화 가능)
  archived, // 보관 (완료된 예약)
}

extension ChatRoomStatusExtension on ChatRoomStatus {
  String get displayName {
    switch (this) {
      case ChatRoomStatus.active:
        return '활성';
      case ChatRoomStatus.archived:
        return '보관';
    }
  }
}
