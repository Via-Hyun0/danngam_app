enum InterestStatus {
  pending,   // 농가가 아직 확인하지 않음
  accepted,  // 농가가 채팅 시작 (chatRoomId 생성됨)
  declined,  // 농가가 거절 (선택사항)
}

extension InterestStatusExtension on InterestStatus {
  String get displayName {
    switch (this) {
      case InterestStatus.pending:
        return '대기중';
      case InterestStatus.accepted:
        return '수락됨';
      case InterestStatus.declined:
        return '거절됨';
    }
  }
}

class Interest {
  final String interestId;
  final String jobId;
  final String userId; // 관심 표시한 파트너 ID
  final String? chatRoomId; // nullable - 농가가 채팅 시작 전까지 null
  final InterestStatus status;
  final DateTime createdAt;

  Interest({
    required this.interestId,
    required this.jobId,
    required this.userId,
    this.chatRoomId,
    this.status = InterestStatus.pending,
    required this.createdAt,
  });
}