import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 장비 상세 정보 Bottom Sheet
/// 장비 아이템 클릭 시 표시
class EquipmentDetailBottomSheet extends StatelessWidget {
  final Equipment equipment;

  const EquipmentDetailBottomSheet({
    super.key,
    required this.equipment,
  });

  /// Bottom Sheet 표시
  static Future<void> show(BuildContext context, Equipment equipment) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => EquipmentDetailBottomSheet(equipment: equipment),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.grey300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    Icons.build,
                    size: 24,
                    color: AppTheme.grey700,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '장비 상세 정보',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),
            ),

            Divider(color: AppTheme.grey300, height: 1),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 장비명
                  _buildInfoRow(
                    icon: Icons.agriculture,
                    label: '장비명',
                    value: equipment.name,
                  ),
                  const SizedBox(height: 16),

                  // 제조사
                  _buildInfoRow(
                    icon: Icons.business,
                    label: '제조사',
                    value: equipment.manufacturer,
                  ),
                  const SizedBox(height: 16),

                  // 모델
                  _buildInfoRow(
                    icon: Icons.label,
                    label: '모델',
                    value: equipment.model,
                  ),
                  const SizedBox(height: 16),

                  // 제조년도
                  _buildInfoRow(
                    icon: Icons.calendar_today,
                    label: '제조년도',
                    value: '${equipment.year}년',
                  ),
                ],
              ),
            ),

            // Close Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grey900,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '닫기',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 정보 행
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 20,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
