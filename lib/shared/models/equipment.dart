enum EquipmentType {
  tractor,
  transplanter,
  drone,
  combine,
  etc,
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