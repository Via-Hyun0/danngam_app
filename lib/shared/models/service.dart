import 'equipment.dart';

/// Service (서비스)
/// 예약 가능한 서비스 (Dry: 건조, Ground: 지상 작업)
class Service {
  final String id;
  final String providerId; // 사업자 User ID
  final String providerName; // 사업자 이름
  final ServiceType type; // 서비스 타입
  final String title; // 서비스 제목
  final String description; // 서비스 설명
  final String location; // 위치 (시/군/구)
  final double distance; // 거리 (km, 의뢰자 기준)
  final double rating; // 평점
  final int completedCount; // 완료 건수
  final int price; // 가격 (만원 단위)
  final String priceUnit; // 가격 단위 (예: "컨테이너당", "시간당", "평당")
  final List<Equipment> equipment; // 보유 장비 (Ground 전용)
  final List<String> reviewSnippets; // 최근 리뷰 간략 텍스트 (최대 2개)
  final DateTime createdAt; // 서비스 등록 시각
  final bool isAvailable; // 예약 가능 여부

  const Service({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.type,
    required this.title,
    required this.description,
    required this.location,
    this.distance = 0.0,
    this.rating = 0.0,
    this.completedCount = 0,
    required this.price,
    this.priceUnit = '',
    this.equipment = const [],
    this.reviewSnippets = const [],
    required this.createdAt,
    this.isAvailable = true,
  });

  Service copyWith({
    String? id,
    String? providerId,
    String? providerName,
    ServiceType? type,
    String? title,
    String? description,
    String? location,
    double? distance,
    double? rating,
    int? completedCount,
    int? price,
    String? priceUnit,
    List<Equipment>? equipment,
    List<String>? reviewSnippets,
    DateTime? createdAt,
    bool? isAvailable,
  }) {
    return Service(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      providerName: providerName ?? this.providerName,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      distance: distance ?? this.distance,
      rating: rating ?? this.rating,
      completedCount: completedCount ?? this.completedCount,
      price: price ?? this.price,
      priceUnit: priceUnit ?? this.priceUnit,
      equipment: equipment ?? this.equipment,
      reviewSnippets: reviewSnippets ?? this.reviewSnippets,
      createdAt: createdAt ?? this.createdAt,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}

/// ServiceType (서비스 타입)
enum ServiceType {
  dry, // 건조 (고추, 당근 등)
  ground, // 지상 작업 (트랙터, 콤바인 등)
}

extension ServiceTypeExtension on ServiceType {
  String get displayName {
    switch (this) {
      case ServiceType.dry:
        return '건조';
      case ServiceType.ground:
        return '지상 작업';
    }
  }

  String get icon {
    switch (this) {
      case ServiceType.dry:
        return '🌶️'; // 임시 (나중에 아이콘으로 교체)
      case ServiceType.ground:
        return '🚜'; // 임시 (나중에 아이콘으로 교체)
    }
  }
}
