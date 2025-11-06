enum CropCategory {
  grain, // 식량작물
  vegetable, // 채소류
  fruit, // 과실류
}

extension CropCategoryExtension on CropCategory {
  String get displayName {
    switch (this) {
      case CropCategory.grain:
        return '식량작물';
      case CropCategory.vegetable:
        return '채소류';
      case CropCategory.fruit:
        return '과실류';
    }
  }

  String get description {
    switch (this) {
      case CropCategory.grain:
        return '벼, 콩, 고구마, 감자, 옥수수';
      case CropCategory.vegetable:
        return '배추, 무, 고추, 양파...';
      case CropCategory.fruit:
        return '사과, 배, 포도, 복숭아...';
    }
  }
}

enum FieldType {
  paddy, // 논
  field, // 밭
  orchard, // 과수원
}

extension FieldTypeExtension on FieldType {
  String get displayName {
    switch (this) {
      case FieldType.paddy:
        return '논';
      case FieldType.field:
        return '밭';
      case FieldType.orchard:
        return '과수';
    }
  }
}

class Crop {
  final String id;
  final String name;
  final CropCategory category;
  final FieldType fieldType;

  const Crop({
    required this.id,
    required this.name,
    required this.category,
    required this.fieldType,
  });
}
