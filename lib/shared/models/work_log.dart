// WorkLog (작업 일지)
// DEV_REQUIREMENTS.md 참조

class WorkLog {
  final String id;
  final String workId;
  final String date; // 작업 날짜 (예: "2024-11-13")
  final double hours; // 작업 시간
  final int progressBefore; // 이전 진행률 (0-100)
  final int progressAfter; // 이후 진행률 (0-100)
  final String content; // 작업 내용
  final List<String> photos; // 사진 URL 목록
  final bool isCompleted; // 완료 여부
  final DateTime createdAt;
  final DateTime? startTime; // 작업 시작 시간 (선택 사항)
  final DateTime? endTime; // 작업 종료 시간 (선택 사항)
  final bool? isPrepWork; // 사전 준비 작업 여부
  final int? dayNumber; // N일차 (사전 준비는 null)

  const WorkLog({
    required this.id,
    required this.workId,
    required this.date,
    required this.hours,
    required this.progressBefore,
    required this.progressAfter,
    required this.content,
    this.photos = const [],
    this.isCompleted = false,
    required this.createdAt,
    this.startTime,
    this.endTime,
    this.isPrepWork,
    this.dayNumber,
  });

  WorkLog copyWith({
    String? id,
    String? workId,
    String? date,
    double? hours,
    int? progressBefore,
    int? progressAfter,
    String? content,
    List<String>? photos,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? startTime,
    DateTime? endTime,
    bool? isPrepWork,
    int? dayNumber,
  }) {
    return WorkLog(
      id: id ?? this.id,
      workId: workId ?? this.workId,
      date: date ?? this.date,
      hours: hours ?? this.hours,
      progressBefore: progressBefore ?? this.progressBefore,
      progressAfter: progressAfter ?? this.progressAfter,
      content: content ?? this.content,
      photos: photos ?? this.photos,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isPrepWork: isPrepWork ?? this.isPrepWork,
      dayNumber: dayNumber ?? this.dayNumber,
    );
  }
}
