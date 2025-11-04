enum EquipmentType {
  tractor,
  transplanter,
  drone,
  combine,
  etc,
}

extension EquipmentTypeExtension on EquipmentType {
  String get displayName {
    switch (this) {
      case EquipmentType.tractor:
        return '트랙터';
      case EquipmentType.transplanter:
        return '이앙기';
      case EquipmentType.drone:
        return '드론';
      case EquipmentType.combine:
        return '콤바인';
      case EquipmentType.etc:
        return '기타';
    }
  }
}

class Equipment {
  final String equipmentId;
  final String ownerId;
  final EquipmentType type;
  final String manufacturer;
  final String model;
  final int year;
  final List<String> imageUrls;
  final DateTime createdAt;

  Equipment({
    required this.equipmentId,
    required this.ownerId,
    required this.type,
    required this.manufacturer,
    required this.model,
    required this.year,
    this.imageUrls = const [],
    required this.createdAt,
  });
}