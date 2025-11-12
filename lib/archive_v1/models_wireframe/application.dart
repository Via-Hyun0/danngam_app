// Application (신청)
// 기존 Interest를 대체하는 모델
// DEV_REQUIREMENTS.md 참조

import 'equipment.dart';

class Application {
  final String id;
  final String jobId;
  final String partnerId;
  final String partnerName;
  final double rating; // 평점 (0.0 ~ 5.0)
  final int completedCount; // 완료 건수
  final double distance; // 거리 (km)
  final List<Equipment> equipment; // 보유 장비
  final String message; // 파트너 메시지
  final List<String> reviewSnippets; // 최근 리뷰 간략 텍스트 (최대 2개)

  // Phase 2: Firebase 연동 준비 - 상태 추적 필드
  final String status; // pending, accepted, rejected
  final DateTime createdAt; // 신청 생성 시각
  final DateTime? acceptedAt; // 수락 시각 (수락된 경우에만)

  const Application({
    required this.id,
    required this.jobId,
    required this.partnerId,
    required this.partnerName,
    required this.rating,
    required this.completedCount,
    required this.distance,
    this.equipment = const [],
    required this.message,
    this.reviewSnippets = const [],
    this.status = 'pending', // 기본값: 대기중
    required this.createdAt,
    this.acceptedAt,
  });

  Application copyWith({
    String? id,
    String? jobId,
    String? partnerId,
    String? partnerName,
    double? rating,
    int? completedCount,
    double? distance,
    List<Equipment>? equipment,
    String? message,
    List<String>? reviewSnippets,
    String? status,
    DateTime? createdAt,
    DateTime? acceptedAt,
  }) {
    return Application(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      rating: rating ?? this.rating,
      completedCount: completedCount ?? this.completedCount,
      distance: distance ?? this.distance,
      equipment: equipment ?? this.equipment,
      message: message ?? this.message,
      reviewSnippets: reviewSnippets ?? this.reviewSnippets,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
    );
  }
}
