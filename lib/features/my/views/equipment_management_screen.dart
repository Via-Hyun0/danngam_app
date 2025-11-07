import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/equipment.dart';

/// 장비 관리 화면 (파트너 전용)
/// - 보유 장비 목록 표시
/// - 대표 장비 배지
/// - 장비 추가 버튼
class EquipmentManagementScreen extends StatelessWidget {
  const EquipmentManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final equipmentList = DummyData.dummyUserEquipment;

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '장비 관리',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: equipmentList.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: equipmentList.length,
              itemBuilder: (context, index) {
                return _buildEquipmentCard(
                  context,
                  equipmentList[index],
                  index == 0, // 첫 번째 장비를 대표 장비로
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _handleAddEquipment(context),
        backgroundColor: AppTheme.grey900,
        foregroundColor: AppTheme.white,
        icon: const Icon(Icons.add),
        label: const Text(
          '장비 추가',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// 장비 카드
  Widget _buildEquipmentCard(
    BuildContext context,
    Equipment equipment,
    bool isRepresentative,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppTheme.grey300, width: 1),
      ),
      child: InkWell(
        onTap: () => _handleEquipmentTap(context, equipment),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 대표 장비 배지 + 장비 이름
              Row(
                children: [
                  if (isRepresentative)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.grey900,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '대표',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.white,
                        ),
                      ),
                    ),
                  if (isRepresentative) const SizedBox(width: 8),
                  Icon(
                    Icons.agriculture,
                    size: 20,
                    color: AppTheme.grey700,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      equipment.name,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppTheme.grey500,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 제조사/모델명
              Row(
                children: [
                  Icon(
                    Icons.business,
                    size: 16,
                    color: AppTheme.grey600,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    equipment.manufacturer,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '·',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    equipment.model,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // 연식
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: AppTheme.grey600,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${equipment.year}년식',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 빈 상태
  Widget _buildEmptyState() {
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
            '장비를 추가하여 작업을 시작하세요',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey500,
            ),
          ),
        ],
      ),
    );
  }

  /// 장비 추가 처리 (Wireframe 단계: 스낵바만)
  void _handleAddEquipment(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('장비 추가 기능 (추후 구현)'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// 장비 카드 탭 처리 (Wireframe 단계: 스낵바만)
  void _handleEquipmentTap(BuildContext context, Equipment equipment) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${equipment.name} 상세 (추후 구현)'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
