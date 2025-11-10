// Equipment (장비)
// DEV_REQUIREMENTS.md 참조

class Equipment {
  final String name; // 장비 이름 (예: "트랙터", "콤바인")
  final String manufacturer; // 제조사 (예: "대동농기계")
  final String model; // 모델명 (예: "DS-800")
  final int year; // 연식 (예: 2022)
  final String status; // 관리 상태 (예: "점검 완료", "점검 필요")
  final String lastWork; // 최근 작업 (예: "2025.11.03 \"파종 작업\"")
  final bool isPrimary; // 대표 장비 여부

  const Equipment({
    required this.name,
    required this.manufacturer,
    required this.model,
    required this.year,
    required this.status,
    required this.lastWork,
    this.isPrimary = false,
  });

  Equipment copyWith({
    String? name,
    String? manufacturer,
    String? model,
    int? year,
    String? status,
    String? lastWork,
    bool? isPrimary,
  }) {
    return Equipment(
      name: name ?? this.name,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      year: year ?? this.year,
      status: status ?? this.status,
      lastWork: lastWork ?? this.lastWork,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }
}
