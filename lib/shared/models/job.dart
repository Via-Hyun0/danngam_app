import 'package:danngam_app/shared/models/crop.dart';

enum JobStatus {
  open,
  matched,
  inProgress,
  completed,
  cancelled,
}

enum PaymentType {
  hourly, // 시급
  daily, // 일급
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
  final String? startTime; // "09:00" 형식
  final String? endTime; // "18:00" 형식

  JobSchedule({
    required this.startDate,
    required this.endDate,
    this.startTime,
    this.endTime,
  });
}

class Job {
  final String jobId;
  final String requesterId;

  // 작물 정보
  final String cropId;
  final String cropName;
  final FieldType fieldType;

  final String type;
  final JobLocation location;
  final JobSchedule schedule;
  final int budget;
  final PaymentType paymentType; // 시급/일급
  final String description;
  final double? area; // 평수
  final List<String> requirements; // 필수 요청사항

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
    required this.cropId,
    required this.cropName,
    required this.fieldType,
    required this.type,
    required this.location,
    required this.schedule,
    required this.budget,
    this.paymentType = PaymentType.daily,
    required this.description,
    this.area,
    this.requirements = const [],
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