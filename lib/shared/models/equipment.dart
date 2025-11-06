// Equipment (장비)
// DEV_REQUIREMENTS.md 참조

class Equipment {
  final String name; // 장비 이름 (예: "트랙터", "콤바인")
  final String manufacturer; // 제조사 (예: "대동농기계")
  final String model; // 모델명 (예: "DS-800")
  final int year; // 연식 (예: 2022)

  const Equipment({
    required this.name,
    required this.manufacturer,
    required this.model,
    required this.year,
  });

  Equipment copyWith({
    String? name,
    String? manufacturer,
    String? model,
    int? year,
  }) {
    return Equipment(
      name: name ?? this.name,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      year: year ?? this.year,
    );
  }
}
