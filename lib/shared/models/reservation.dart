/// Reservation (예약)
/// 서비스 예약 요청부터 완료까지의 전체 라이프사이클
class Reservation {
  final String id;
  final String serviceId; // 서비스 ID
  final String timeslotId; // 예약 시간대 ID
  final String clientId; // 의뢰자 User ID
  final String clientName; // 의뢰자 이름
  final String providerId; // 사업자 User ID
  final String providerName; // 사업자 이름
  final ReservationStatus status; // 예약 상태
  final DateTime startDate; // 시작 날짜
  final DateTime? endDate; // 종료 날짜 (optional, Dry 전용)
  final String location; // 작업 위치
  final String? requestMessage; // 예약 요청 메시지
  final int totalPrice; // 총 가격 (만원 단위)
  final String priceUnit; // 가격 단위
  final int? quantity; // 수량 (Dry: 컨테이너 수, Ground: 평수 등)
  final DateTime createdAt; // 예약 요청 시각
  final DateTime? confirmedAt; // 예약 확정 시각
  final DateTime? startedAt; // 서비스 시작 시각
  final DateTime? completedAt; // 서비스 완료 시각
  final DateTime? cancelledAt; // 취소 시각
  final String? cancellationReason; // 취소 사유

  // Dry 전용 필드 (IoT 모니터링)
  final double? currentTemperature; // 현재 온도 (°C)
  final double? currentHumidity; // 현재 습도 (%)
  final int? progress; // 진행률 (0-100%)

  const Reservation({
    required this.id,
    required this.serviceId,
    required this.timeslotId,
    required this.clientId,
    required this.clientName,
    required this.providerId,
    required this.providerName,
    this.status = ReservationStatus.requested,
    required this.startDate,
    this.endDate,
    required this.location,
    this.requestMessage,
    required this.totalPrice,
    required this.priceUnit,
    this.quantity,
    required this.createdAt,
    this.confirmedAt,
    this.startedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancellationReason,
    this.currentTemperature,
    this.currentHumidity,
    this.progress,
  });

  Reservation copyWith({
    String? id,
    String? serviceId,
    String? timeslotId,
    String? clientId,
    String? clientName,
    String? providerId,
    String? providerName,
    ReservationStatus? status,
    DateTime? startDate,
    DateTime? endDate,
    String? location,
    String? requestMessage,
    int? totalPrice,
    String? priceUnit,
    int? quantity,
    DateTime? createdAt,
    DateTime? confirmedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
    String? cancellationReason,
    double? currentTemperature,
    double? currentHumidity,
    int? progress,
  }) {
    return Reservation(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      timeslotId: timeslotId ?? this.timeslotId,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      providerId: providerId ?? this.providerId,
      providerName: providerName ?? this.providerName,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      location: location ?? this.location,
      requestMessage: requestMessage ?? this.requestMessage,
      totalPrice: totalPrice ?? this.totalPrice,
      priceUnit: priceUnit ?? this.priceUnit,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      currentTemperature: currentTemperature ?? this.currentTemperature,
      currentHumidity: currentHumidity ?? this.currentHumidity,
      progress: progress ?? this.progress,
    );
  }
}

/// ReservationStatus (예약 상태)
enum ReservationStatus {
  requested, // 예약 요청됨
  confirmed, // 예약 확정됨
  inProgress, // 서비스 진행중
  completed, // 서비스 완료
  cancelled, // 취소됨
}

extension ReservationStatusExtension on ReservationStatus {
  String get displayName {
    switch (this) {
      case ReservationStatus.requested:
        return '요청됨';
      case ReservationStatus.confirmed:
        return '확정됨';
      case ReservationStatus.inProgress:
        return '진행중';
      case ReservationStatus.completed:
        return '완료';
      case ReservationStatus.cancelled:
        return '취소됨';
    }
  }

  String get color {
    switch (this) {
      case ReservationStatus.requested:
        return 'orange';
      case ReservationStatus.confirmed:
        return 'blue';
      case ReservationStatus.inProgress:
        return 'green';
      case ReservationStatus.completed:
        return 'grey';
      case ReservationStatus.cancelled:
        return 'red';
    }
  }
}
