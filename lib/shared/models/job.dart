import 'package:danngam_app/shared/models/crop.dart';

// TODO: Riverpod 도입 시 상태 관리 리팩토링 필요
// 현재는 와이어프레임용 임시 구조로 하나의 enum에 모든 상태 혼재
// 최종 구조: Job(공고), Contract(계약), WorkLog(작업) 3단계 분리
// 상세 설계: docs/STATE_MANAGEMENT.md 참고
//
// 마이그레이션:
//   JobStatus.open → JobPostingStatus.open
//   JobStatus.negotiating → ContractStatus.negotiating
//   JobStatus.matched → ContractStatus.farmerConfirmed
//   JobStatus.inProgress → WorkStatus.inProgress
//   JobStatus.completed → WorkStatus.completed
enum JobStatus {
  open,        // 모집중
  negotiating, // 논의중 (채팅 활발)
  matched,     // 마감 (파트너 확정)
  inProgress,  // 진행중
  completed,   // 완료
  cancelled,   // 취소 (사용 안함, deprecated)
  deleted,     // 삭제
}

extension JobStatusExtension on JobStatus {
  String get displayName {
    switch (this) {
      case JobStatus.open:
        return '모집중';
      case JobStatus.negotiating:
        return '논의중';
      case JobStatus.matched:
        return '마감';
      case JobStatus.inProgress:
        return '진행중';
      case JobStatus.completed:
        return '완료';
      case JobStatus.cancelled:
        return '취소됨';
      case JobStatus.deleted:
        return '삭제됨';
    }
  }

  int get badgeColorValue {
    switch (this) {
      case JobStatus.open:
        return 0xFFE0E0E0; // Colors.grey[300]
      case JobStatus.negotiating:
        return 0xFFBDBDBD; // Colors.grey[400]
      case JobStatus.matched:
        return 0xFF757575; // Colors.grey[600]
      case JobStatus.inProgress:
        return 0xFF424242; // Colors.grey[800]
      case JobStatus.completed:
        return 0xFF000000; // Colors.black
      case JobStatus.cancelled:
        return 0xFFBDBDBD; // Colors.grey[400]
      case JobStatus.deleted:
        return 0xFFBDBDBD; // Colors.grey[400]
    }
  }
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

  // 상태 (TODO: Riverpod 도입 시 아래 필드들을 Contract/WorkLog 모델로 분리)
  final JobStatus status;

  // 매칭 (TODO: Contract 모델로 이동 예정)
  final String? confirmedProviderId;
  final int? agreedAmount;

  // 진행 (TODO: WorkLog 모델로 이동 예정)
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