import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/core/constants/equipment_types.dart';

class EquipmentConfirmDialog extends StatelessWidget {
  final EquipmentType? equipmentType;
  final String? detailedTypeId;
  final String manufacturer;
  final String model;
  final String year;

  const EquipmentConfirmDialog({
    super.key,
    required this.equipmentType,
    this.detailedTypeId,
    required this.manufacturer,
    required this.model,
    required this.year,
  });

  String _getEquipmentTypeName() {
    if (equipmentType == null) return '';

    // 기타 장비이고 세부 타입이 선택된 경우
    if (equipmentType == EquipmentType.etc && detailedTypeId != null) {
      final detailedType = DetailedEquipmentTypes.findById(detailedTypeId!);
      if (detailedType != null) {
        return '기타 (${detailedType.name})';
      }
    }

    // 기본 장비 타입
    switch (equipmentType!) {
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

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 타이틀
            Text(
              '등록 정보 확인',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[900],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '아래 정보로 등록하시겠습니까?',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // 정보 표시
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('장비 종류', _getEquipmentTypeName()),
                  const SizedBox(height: 12),
                  _buildInfoRow('제조사', manufacturer),
                  const SizedBox(height: 12),
                  _buildInfoRow('모델명', model),
                  const SizedBox(height: 12),
                  _buildInfoRow('연식', '$year년'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 버튼들
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('수정하기'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('이대로 등록'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[900],
            ),
          ),
        ),
      ],
    );
  }
}
