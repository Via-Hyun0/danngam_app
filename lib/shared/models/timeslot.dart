/// Timeslot (예약 가능 시간대)
/// 서비스별 예약 가능한 날짜/시간 관리
class Timeslot {
  final String id;
  final String serviceId; // 서비스 ID
  final DateTime date; // 날짜
  final String? timeRange; // 시간 범위 (optional, "09:00-12:00" 형식)
  final TimeslotStatus status; // 예약 가능 상태
  final String? reservationId; // 예약 ID (booked 상태일 경우)
  final int capacity; // 최대 예약 가능 수 (동시 처리 가능 건수)
  final int currentBookings; // 현재 예약 건수
  final String? note; // 메모 (사업자 전용, 예: "장비 점검")

  const Timeslot({
    required this.id,
    required this.serviceId,
    required this.date,
    this.timeRange,
    this.status = TimeslotStatus.available,
    this.reservationId,
    this.capacity = 1,
    this.currentBookings = 0,
    this.note,
  });

  bool get isAvailable =>
      status == TimeslotStatus.available && currentBookings < capacity;

  Timeslot copyWith({
    String? id,
    String? serviceId,
    DateTime? date,
    String? timeRange,
    TimeslotStatus? status,
    String? reservationId,
    int? capacity,
    int? currentBookings,
    String? note,
  }) {
    return Timeslot(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      date: date ?? this.date,
      timeRange: timeRange ?? this.timeRange,
      status: status ?? this.status,
      reservationId: reservationId ?? this.reservationId,
      capacity: capacity ?? this.capacity,
      currentBookings: currentBookings ?? this.currentBookings,
      note: note ?? this.note,
    );
  }
}

/// TimeslotStatus (시간대 상태)
enum TimeslotStatus {
  available, // 예약 가능
  booked, // 예약됨
  blocked, // 차단됨 (사업자가 예약 불가 설정)
}

extension TimeslotStatusExtension on TimeslotStatus {
  String get displayName {
    switch (this) {
      case TimeslotStatus.available:
        return '예약 가능';
      case TimeslotStatus.booked:
        return '예약됨';
      case TimeslotStatus.blocked:
        return '예약 불가';
    }
  }

  String get color {
    switch (this) {
      case TimeslotStatus.available:
        return 'green';
      case TimeslotStatus.booked:
        return 'grey';
      case TimeslotStatus.blocked:
        return 'red';
    }
  }
}
