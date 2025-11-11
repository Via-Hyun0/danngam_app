// ChatRoom (채팅방)
// DEV_REQUIREMENTS.md 참조

class ChatRoom {
  final String id;
  final String jobId;
  final String jobTitle;
  final String status; // pending, in-progress, completed, canceled
  final String role; // farm, partner
  final String categoryIcon; // 카테고리 아이콘 (Material Icons 이름)
  final String location;
  final String? workPeriod; // 작업 기간 (예: "11.14~11.16")
  final String lastMessage;
  final String lastMessageTime; // 시간 텍스트 (예: "10분 전")
  final bool unread;
  final int? applicantCount; // 신청자 수 (대기 중일 때만)

  const ChatRoom({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.status,
    required this.role,
    required this.categoryIcon,
    required this.location,
    this.workPeriod,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unread = false,
    this.applicantCount,
  });

  ChatRoom copyWith({
    String? id,
    String? jobId,
    String? jobTitle,
    String? status,
    String? role,
    String? categoryIcon,
    String? location,
    String? workPeriod,
    String? lastMessage,
    String? lastMessageTime,
    bool? unread,
    int? applicantCount,
  }) {
    return ChatRoom(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      jobTitle: jobTitle ?? this.jobTitle,
      status: status ?? this.status,
      role: role ?? this.role,
      categoryIcon: categoryIcon ?? this.categoryIcon,
      location: location ?? this.location,
      workPeriod: workPeriod ?? this.workPeriod,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unread: unread ?? this.unread,
      applicantCount: applicantCount ?? this.applicantCount,
    );
  }
}
