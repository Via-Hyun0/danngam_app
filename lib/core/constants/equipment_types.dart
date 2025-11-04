/// 농기계 세부 카테고리 정의
///
/// 기본 카테고리는 Equipment 모델의 EquipmentType enum 사용
/// "기타" 선택 시 아래 세부 카테고리에서 선택

/// 세부 농기계 카테고리
enum DetailedEquipmentCategory {
  // 경운/정지
  cultivationTillage,

  // 관리
  maintenance,

  // 방제
  pestControl,

  // 수확
  harvesting,

  // 운반
  transportation,

  // 건조/가공
  dryingProcessing,

  // 기타
  other,
}

/// 세부 농기계 타입
class DetailedEquipmentType {
  final String id;
  final String name;
  final DetailedEquipmentCategory category;

  const DetailedEquipmentType({
    required this.id,
    required this.name,
    required this.category,
  });
}

/// 세부 농기계 목록
class DetailedEquipmentTypes {
  // 경운/정지
  static const cultivator = DetailedEquipmentType(
    id: 'cultivator',
    name: '경운기',
    category: DetailedEquipmentCategory.cultivationTillage,
  );

  static const rotavator = DetailedEquipmentType(
    id: 'rotavator',
    name: '로터베이터',
    category: DetailedEquipmentCategory.cultivationTillage,
  );

  static const harrow = DetailedEquipmentType(
    id: 'harrow',
    name: '써레',
    category: DetailedEquipmentCategory.cultivationTillage,
  );

  static const plow = DetailedEquipmentType(
    id: 'plow',
    name: '쟁기',
    category: DetailedEquipmentCategory.cultivationTillage,
  );

  // 관리
  static const powerTiller = DetailedEquipmentType(
    id: 'power_tiller',
    name: '관리기',
    category: DetailedEquipmentCategory.maintenance,
  );

  static const brushCutter = DetailedEquipmentType(
    id: 'brush_cutter',
    name: '예초기',
    category: DetailedEquipmentCategory.maintenance,
  );

  static const weeder = DetailedEquipmentType(
    id: 'weeder',
    name: '제초기',
    category: DetailedEquipmentCategory.maintenance,
  );

  static const ridger = DetailedEquipmentType(
    id: 'ridger',
    name: '배토기',
    category: DetailedEquipmentCategory.maintenance,
  );

  // 방제
  static const sprayer = DetailedEquipmentType(
    id: 'sprayer',
    name: '방제기',
    category: DetailedEquipmentCategory.pestControl,
  );

  static const spreader = DetailedEquipmentType(
    id: 'spreader',
    name: '살포기',
    category: DetailedEquipmentCategory.pestControl,
  );

  static const mistBlower = DetailedEquipmentType(
    id: 'mist_blower',
    name: '분무기',
    category: DetailedEquipmentCategory.pestControl,
  );

  // 수확
  static const excavator = DetailedEquipmentType(
    id: 'excavator',
    name: '굴삭기',
    category: DetailedEquipmentCategory.harvesting,
  );

  static const harvester = DetailedEquipmentType(
    id: 'harvester',
    name: '수확기',
    category: DetailedEquipmentCategory.harvesting,
  );

  static const thresher = DetailedEquipmentType(
    id: 'thresher',
    name: '탈곡기',
    category: DetailedEquipmentCategory.harvesting,
  );

  // 운반
  static const forklift = DetailedEquipmentType(
    id: 'forklift',
    name: '지게차',
    category: DetailedEquipmentCategory.transportation,
  );

  static const carrier = DetailedEquipmentType(
    id: 'carrier',
    name: '운반차',
    category: DetailedEquipmentCategory.transportation,
  );

  static const truck = DetailedEquipmentType(
    id: 'truck',
    name: '트럭',
    category: DetailedEquipmentCategory.transportation,
  );

  // 건조/가공
  static const dryer = DetailedEquipmentType(
    id: 'dryer',
    name: '건조기',
    category: DetailedEquipmentCategory.dryingProcessing,
  );

  static const riceMiller = DetailedEquipmentType(
    id: 'rice_miller',
    name: '정미기',
    category: DetailedEquipmentCategory.dryingProcessing,
  );

  static const sorter = DetailedEquipmentType(
    id: 'sorter',
    name: '선별기',
    category: DetailedEquipmentCategory.dryingProcessing,
  );

  // 기타
  static const otherEquipment = DetailedEquipmentType(
    id: 'other',
    name: '기타 농기계',
    category: DetailedEquipmentCategory.other,
  );

  /// 전체 세부 장비 목록
  static const List<DetailedEquipmentType> all = [
    // 경운/정지
    cultivator,
    rotavator,
    harrow,
    plow,

    // 관리
    powerTiller,
    brushCutter,
    weeder,
    ridger,

    // 방제
    sprayer,
    spreader,
    mistBlower,

    // 수확
    excavator,
    harvester,
    thresher,

    // 운반
    forklift,
    carrier,
    truck,

    // 건조/가공
    dryer,
    riceMiller,
    sorter,

    // 기타
    otherEquipment,
  ];

  /// 카테고리별 장비 목록 가져오기
  static List<DetailedEquipmentType> getByCategory(DetailedEquipmentCategory category) {
    return all.where((type) => type.category == category).toList();
  }

  /// ID로 장비 찾기
  static DetailedEquipmentType? findById(String id) {
    try {
      return all.firstWhere((type) => type.id == id);
    } catch (e) {
      return null;
    }
  }
}

/// 세부 카테고리 이름 매핑
extension DetailedEquipmentCategoryExtension on DetailedEquipmentCategory {
  String get displayName {
    switch (this) {
      case DetailedEquipmentCategory.cultivationTillage:
        return '경운/정지';
      case DetailedEquipmentCategory.maintenance:
        return '관리';
      case DetailedEquipmentCategory.pestControl:
        return '방제';
      case DetailedEquipmentCategory.harvesting:
        return '수확';
      case DetailedEquipmentCategory.transportation:
        return '운반';
      case DetailedEquipmentCategory.dryingProcessing:
        return '건조/가공';
      case DetailedEquipmentCategory.other:
        return '기타';
    }
  }
}
