// Job (작업 공고)
// DEV_REQUIREMENTS.md 섹션 6.1 기준

class Job {
  final String id;
  final String category; // 경운·정지, 파종·이식, 방제·시비, 재배·관리, 수확·운반, 기타 지원
  final String title;
  final String farmName;
  final String location;
  final String date; // 날짜 텍스트 (예: "11.13~11.15")
  final String time; // 작업 시간 텍스트 (예: "약 8시간")
  final String price; // 단가 텍스트 (예: "35만원")
  final double distance; // 거리 (km)
  final double area; // 면적 (ha)
  final String equipment; // 필요 장비 (예: "콤바인", "트랙터")
  final String description; // 작업 상세 설명
  final String status; // pending, in-progress, completed

  const Job({
    required this.id,
    required this.category,
    required this.title,
    required this.farmName,
    required this.location,
    required this.date,
    required this.time,
    required this.price,
    required this.distance,
    required this.area,
    required this.equipment,
    required this.description,
    this.status = 'pending',
  });

  Job copyWith({
    String? id,
    String? category,
    String? title,
    String? farmName,
    String? location,
    String? date,
    String? time,
    String? price,
    double? distance,
    double? area,
    String? equipment,
    String? description,
    String? status,
  }) {
    return Job(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      farmName: farmName ?? this.farmName,
      location: location ?? this.location,
      date: date ?? this.date,
      time: time ?? this.time,
      price: price ?? this.price,
      distance: distance ?? this.distance,
      area: area ?? this.area,
      equipment: equipment ?? this.equipment,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }
}
