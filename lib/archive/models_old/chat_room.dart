enum ChatRoomStatus {
  active,
  expired,
}

class ChatRoom {
  final String chatRoomId;
  final String jobId;
  final String requesterId;
  final String providerId;

  final bool quotationSent;
  final String? quotationId;

  final ChatRoomStatus status;
  final DateTime expiresAt;

  final DateTime lastMessageAt;
  final String lastMessage;
  final DateTime createdAt;

  ChatRoom({
    required this.chatRoomId,
    required this.jobId,
    required this.requesterId,
    required this.providerId,
    this.quotationSent = false,
    this.quotationId,
    this.status = ChatRoomStatus.active,
    required this.expiresAt,
    required this.lastMessageAt,
    this.lastMessage = '',
    required this.createdAt,
  });
}