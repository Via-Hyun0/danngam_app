enum JobStatus {
  open,
  matched,
  inProgress,
  completed,
  cancelled,
}

class JobLocation {
  final double latitude;
  final double longitude;
  final String address;

  JobLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });
}

class JobSchedule {
  final DateTime startDate;
  final DateTime endDate;

  JobSchedule({
    required this.startDate,
    required this.endDate,
  });
}

class Job {
  final String jobId;
  final String requesterId;
  final String type;
  final JobLocation location;
  final JobSchedule schedule;
  final int budget;
  final String description;

  // 상태
  final JobStatus status;

  // 매칭
  final String? confirmedProviderId;
  final int? agreedAmount;

  // 진행
  final DateTime? startedAt;
  final DateTime? completedAt;

  // 통계
  final int interestCount;
  final int chatCount;

  final DateTime createdAt;

  Job({
    required this.jobId,
    required this.requesterId,
    required this.type,
    required this.location,
    required this.schedule,
    required this.budget,
    required this.description,
    this.status = JobStatus.open,
    this.confirmedProviderId,
    this.agreedAmount,
    this.startedAt,
    this.completedAt,
    this.interestCount = 0,
    this.chatCount = 0,
    required this.createdAt,
  });
}