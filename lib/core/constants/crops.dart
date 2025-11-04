import 'package:danngam_app/shared/models/crop.dart';

class Crops {
  // 식량작물 (5개)
  static const rice = Crop(
    id: 'rice',
    name: '벼',
    category: CropCategory.grain,
    fieldType: FieldType.paddy,
  );

  static const soybean = Crop(
    id: 'soybean',
    name: '콩',
    category: CropCategory.grain,
    fieldType: FieldType.field,
  );

  static const sweetPotato = Crop(
    id: 'sweet_potato',
    name: '고구마',
    category: CropCategory.grain,
    fieldType: FieldType.field,
  );

  static const potato = Crop(
    id: 'potato',
    name: '감자',
    category: CropCategory.grain,
    fieldType: FieldType.field,
  );

  static const corn = Crop(
    id: 'corn',
    name: '옥수수',
    category: CropCategory.grain,
    fieldType: FieldType.field,
  );

  // 채소류 (10개)
  static const cabbage = Crop(
    id: 'cabbage',
    name: '배추',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const radish = Crop(
    id: 'radish',
    name: '무',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const pepper = Crop(
    id: 'pepper',
    name: '고추',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const onion = Crop(
    id: 'onion',
    name: '양파',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const garlic = Crop(
    id: 'garlic',
    name: '마늘',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const greenOnion = Crop(
    id: 'green_onion',
    name: '대파',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const watermelon = Crop(
    id: 'watermelon',
    name: '수박',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const strawberry = Crop(
    id: 'strawberry',
    name: '딸기',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const tomato = Crop(
    id: 'tomato',
    name: '토마토',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  static const cucumber = Crop(
    id: 'cucumber',
    name: '오이',
    category: CropCategory.vegetable,
    fieldType: FieldType.field,
  );

  // 과실류 (5개)
  static const apple = Crop(
    id: 'apple',
    name: '사과',
    category: CropCategory.fruit,
    fieldType: FieldType.orchard,
  );

  static const pear = Crop(
    id: 'pear',
    name: '배',
    category: CropCategory.fruit,
    fieldType: FieldType.orchard,
  );

  static const grape = Crop(
    id: 'grape',
    name: '포도',
    category: CropCategory.fruit,
    fieldType: FieldType.orchard,
  );

  static const peach = Crop(
    id: 'peach',
    name: '복숭아',
    category: CropCategory.fruit,
    fieldType: FieldType.orchard,
  );

  static const persimmon = Crop(
    id: 'persimmon',
    name: '감',
    category: CropCategory.fruit,
    fieldType: FieldType.orchard,
  );

  // 전체 작물 목록
  static const List<Crop> all = [
    // 식량작물
    rice,
    soybean,
    sweetPotato,
    potato,
    corn,
    // 채소류
    cabbage,
    radish,
    pepper,
    onion,
    garlic,
    greenOnion,
    watermelon,
    strawberry,
    tomato,
    cucumber,
    // 과실류
    apple,
    pear,
    grape,
    peach,
    persimmon,
  ];

  // 카테고리별 작물
  static List<Crop> getByCategory(CropCategory category) {
    return all.where((crop) => crop.category == category).toList();
  }

  // ID로 작물 찾기
  static Crop? findById(String id) {
    try {
      return all.firstWhere((crop) => crop.id == id);
    } catch (e) {
      return null;
    }
  }
}

// 경작지 유형별 작업 목록
class TasksByFieldType {
  // 논농사 (5개)
  static const List<String> paddyTasks = [
    '경운/정지',
    '이앙/파종',
    '방제',
    '수확',
    '운송',
  ];

  // 밭농사 (7개)
  static const List<String> fieldTasks = [
    '경운',
    '파종',
    '관수',
    '방제',
    '수확',
    '탈곡',
    '운송',
  ];

  // 과수원 (5개)
  static const List<String> orchardTasks = [
    '전정',
    '적화/적과',
    '방제',
    '수확',
    '운송',
  ];

  // 경작지 유형으로 작업 목록 반환
  static List<String> getTasksForFieldType(FieldType fieldType) {
    switch (fieldType) {
      case FieldType.paddy:
        return paddyTasks;
      case FieldType.field:
        return fieldTasks;
      case FieldType.orchard:
        return orchardTasks;
    }
  }
}
