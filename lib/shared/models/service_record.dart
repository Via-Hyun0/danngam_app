/// ServiceRecord (서비스 이행 기록)
/// 서비스 진행 중 기록되는 상세 로그
class ServiceRecord {
  final String id;
  final String reservationId; // 예약 ID
  final DateTime timestamp; // 기록 시각
  final String title; // 제목
  final String content; // 내용
  final List<String> photos; // 사진 URL 목록

  // Dry 전용 필드 (IoT 센서 데이터)
  final double? temperature; // 온도 (°C)
  final double? humidity; // 습도 (%)
  final int? progress; // 진행률 (0-100%)

  // Ground 전용 필드 (위치 데이터)
  final double? latitude; // 위도
  final double? longitude; // 경도
  final String? address; // 주소

  const ServiceRecord({
    required this.id,
    required this.reservationId,
    required this.timestamp,
    required this.title,
    this.content = '',
    this.photos = const [],
    this.temperature,
    this.humidity,
    this.progress,
    this.latitude,
    this.longitude,
    this.address,
  });

  ServiceRecord copyWith({
    String? id,
    String? reservationId,
    DateTime? timestamp,
    String? title,
    String? content,
    List<String>? photos,
    double? temperature,
    double? humidity,
    int? progress,
    double? latitude,
    double? longitude,
    String? address,
  }) {
    return ServiceRecord(
      id: id ?? this.id,
      reservationId: reservationId ?? this.reservationId,
      timestamp: timestamp ?? this.timestamp,
      title: title ?? this.title,
      content: content ?? this.content,
      photos: photos ?? this.photos,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      progress: progress ?? this.progress,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
    );
  }
}
