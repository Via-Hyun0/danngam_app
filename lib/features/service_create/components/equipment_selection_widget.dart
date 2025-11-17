import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/equipment.dart';

/// EquipmentSelectionWidget (장비 선택 위젯)
/// Ground 서비스 등록 시 사용할 장비를 선택
class EquipmentSelectionWidget extends StatefulWidget {
  final List<Equipment> initialSelected;
  final ValueChanged<List<Equipment>> onSelectionChanged;

  const EquipmentSelectionWidget({
    super.key,
    required this.initialSelected,
    required this.onSelectionChanged,
  });

  @override
  State<EquipmentSelectionWidget> createState() =>
      _EquipmentSelectionWidgetState();
}

class _EquipmentSelectionWidgetState extends State<EquipmentSelectionWidget> {
  late List<Equipment> _selectedEquipment;

  // 더미 장비 목록 (와이어프레임용)
  // 실제로는 currentUserProvider의 장비 목록을 사용해야 함
  final List<Equipment> _availableEquipment = const [
    Equipment(
      name: '트랙터',
      manufacturer: '대동농기계',
      model: 'DS-800',
      year: 2022,
      status: '점검 완료',
      lastWork: '2025.11.10 "경운 작업"',
      isPrimary: true,
    ),
    Equipment(
      name: '콤바인',
      manufacturer: 'TYM',
      model: 'T7000',
      year: 2023,
      status: '점검 완료',
      lastWork: '2025.11.08 "벼 수확"',
      isPrimary: false,
    ),
    Equipment(
      name: '파종기',
      manufacturer: 'LS엠트론',
      model: 'SP-500',
      year: 2021,
      status: '점검 완료',
      lastWork: '2025.11.05 "옥수수 파종"',
      isPrimary: false,
    ),
    Equipment(
      name: '로타리',
      manufacturer: '동양물산기업',
      model: 'RT-1800',
      year: 2020,
      status: '점검 완료',
      lastWork: '2025.11.12 "정지 작업"',
      isPrimary: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedEquipment = List.from(widget.initialSelected);
  }

  void _toggleSelection(Equipment equipment) {
    setState(() {
      final isSelected = _selectedEquipment.any((e) => e.name == equipment.name);

      if (isSelected) {
        _selectedEquipment.removeWhere((e) => e.name == equipment.name);
      } else {
        _selectedEquipment.add(equipment);
      }

      widget.onSelectionChanged(_selectedEquipment);
    });
  }

  bool _isSelected(Equipment equipment) {
    return _selectedEquipment.any((e) => e.name == equipment.name);
  }

  @override
  Widget build(BuildContext context) {
    if (_availableEquipment.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.agriculture_outlined,
              size: 64,
              color: AppTheme.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '등록된 장비가 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.grey600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'MY 페이지에서 장비를 먼저 등록해주세요',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey500,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${_selectedEquipment.length}개 선택됨',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _availableEquipment.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final equipment = _availableEquipment[index];
            final isSelected = _isSelected(equipment);

            return GestureDetector(
              onTap: () => _toggleSelection(equipment),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.grey100 : AppTheme.white,
                  border: Border.all(
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                    width: isSelected ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    // Checkbox
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.grey900 : AppTheme.white,
                        border: Border.all(
                          color: isSelected ? AppTheme.grey900 : AppTheme.grey400,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: AppTheme.white,
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),

                    // Equipment Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                equipment.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.grey900,
                                ),
                              ),
                              if (equipment.isPrimary) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.grey900,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    '주장비',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.white,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${equipment.manufacturer} · ${equipment.model} (${equipment.year}년)',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.grey600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 14,
                                color: AppTheme.grey600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                equipment.status,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.grey600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
