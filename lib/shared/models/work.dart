// Work (계약 작업)
// DEV_REQUIREMENTS.md 섹션 6.2 기준

class Work {
  final String id;
  final String jobId;
  final String role; // farm, partner
  final String status; // today, scheduled, in-progress, inspection, completed
  final String title;
  final String location;
  final String dateRange; // 날짜 범위 텍스트 (예: "2024.11.13 - 11.15")
  final String partnerName; // 상대방 이름
  final int hourlyRate; // 시급 (만원)
  final double totalHours; // 누적 작업 시간
  final int progress; // 진행률 (0-100)
  final int logCount; // 일지 건수
  final int totalCost; // 총 예상 비용 (만원)

  const Work({
    required this.id,
    required this.jobId,
    required this.role,
    required this.status,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.partnerName,
    required this.hourlyRate,
    this.totalHours = 0,
    this.progress = 0,
    this.logCount = 0,
    this.totalCost = 0,
  });

  Work copyWith({
    String? id,
    String? jobId,
    String? role,
    String? status,
    String? title,
    String? location,
    String? dateRange,
    String? partnerName,
    int? hourlyRate,
    double? totalHours,
    int? progress,
    int? logCount,
    int? totalCost,
  }) {
    return Work(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      role: role ?? this.role,
      status: status ?? this.status,
      title: title ?? this.title,
      location: location ?? this.location,
      dateRange: dateRange ?? this.dateRange,
      partnerName: partnerName ?? this.partnerName,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      totalHours: totalHours ?? this.totalHours,
      progress: progress ?? this.progress,
      logCount: logCount ?? this.logCount,
      totalCost: totalCost ?? this.totalCost,
    );
  }
}
