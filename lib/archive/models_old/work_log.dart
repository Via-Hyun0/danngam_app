class WorkLog {
  final String logId;
  final String jobId;
  final String chatRoomId;
  final String authorId;

  final String content;
  final List<String> imageUrls;
  final int progressRate; // 작업 진행률 (0-100)

  final bool isSystemLog;
  final DateTime createdAt;

  WorkLog({
    required this.logId,
    required this.jobId,
    required this.chatRoomId,
    required this.authorId,
    required this.content,
    this.imageUrls = const [],
    this.progressRate = 0,
    this.isSystemLog = false,
    required this.createdAt,
  });
}
