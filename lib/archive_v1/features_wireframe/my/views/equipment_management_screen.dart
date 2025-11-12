import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/equipment.dart';

/// 장비 관리 화면 (파트너 전용)
/// HTML 디자인 기준으로 재구성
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
          '내 장비 정보 관리',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: equipmentList.isEmpty
          ? _buildEmptyState(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 안내 텍스트
                  Text(
                    '보유 중인 장비를 관리하고 대표 장비를 설정할 수 있습니다.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 섹션 제목
                  Text(
                    '보유 장비 목록',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 장비 목록
                  ...equipmentList.map(
                    (equipment) => _buildEquipmentCard(context, equipment),
                  ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _handleAddEquipment(context),
        backgroundColor: AppTheme.grey900,
        foregroundColor: AppTheme.white,
        child: const Icon(Icons.add, size: 24),
      ),
    );
  }

  /// 장비 카드 (HTML 디자인 기준)
  Widget _buildEquipmentCard(BuildContext context, Equipment equipment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: equipment.isPrimary ? AppTheme.grey100 : AppTheme.white,
        border: Border.all(
          color: equipment.isPrimary ? AppTheme.grey900 : AppTheme.grey300,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppTheme.grey900.withValues(alpha: 0.05),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 상단: 아이콘 + 장비 정보
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 장비 아이콘
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.grey200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getEquipmentIcon(equipment.name),
                  size: 28,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(width: 12),

              // 장비 정보
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 장비명(모델명) + 대표 장비 배지
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${equipment.name} (${equipment.model})',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ),
                        if (equipment.isPrimary) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.grey900,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '대표 장비',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),

                    // 관리 상태
                    Text(
                      '관리 상태: ${equipment.status}',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey600,
                      ),
                    ),
                    const SizedBox(height: 3),

                    // 최근 작업
                    Text(
                      '최근 작업: ${equipment.lastWork}',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 구분선
          const SizedBox(height: 12),
          Divider(
            color: AppTheme.grey200,
            thickness: 1,
            height: 1,
          ),
          const SizedBox(height: 12),

          // 하단 버튼 영역
          Row(
            children: [
              // 대표 설정 버튼 (또는 대표 장비 표시)
              Expanded(
                child: equipment.isPrimary
                    ? OutlinedButton(
                        onPressed: null,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppTheme.grey900),
                          backgroundColor: AppTheme.grey900,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          '대표 장비',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : OutlinedButton(
                        onPressed: () => _handleSetPrimary(context, equipment),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppTheme.grey400),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          '대표 설정',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey900,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 8),

              // 수정 버튼
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _handleEdit(context, equipment),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppTheme.grey400),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    '수정',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // 삭제 버튼
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _handleDelete(context, equipment),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppTheme.grey400),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    '삭제',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 빈 상태
  Widget _buildEmptyState(BuildContext context) {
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
            '아직 등록된 장비가 없습니다.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.grey700,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '사용 중인 농기계를 등록하고 작업 신뢰도를 높이세요.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => _handleAddEquipment(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.grey900,
              foregroundColor: AppTheme.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              '새 장비 등록',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 장비명에 따른 Material Icons 반환
  IconData _getEquipmentIcon(String equipment) {
    switch (equipment) {
      case '트랙터':
        return Icons.local_shipping;
      case '콤바인':
        return Icons.agriculture;
      case '이앙기':
        return Icons.eco;
      case '파종기':
        return Icons.grass;
      case '드론':
        return Icons.flight;
      case '분무기':
        return Icons.opacity;
      case '제초기':
        return Icons.cleaning_services;
      case '전지가위':
        return Icons.content_cut;
      case '수확기':
        return Icons.shopping_basket;
      case '공구세트':
        return Icons.build;
      case '설치도구':
        return Icons.handyman;
      case '로터베이터':
        return Icons.agriculture;
      default:
        return Icons.build;
    }
  }

  /// 대표 설정 처리
  void _handleSetPrimary(BuildContext context, Equipment equipment) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${equipment.name}을(를) 대표 장비로 설정했습니다'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// 수정 처리
  void _handleEdit(BuildContext context, Equipment equipment) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${equipment.name} 수정 (추후 구현)'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// 삭제 처리
  void _handleDelete(BuildContext context, Equipment equipment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.white,
        title: Text(
          '장비 삭제',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        content: Text(
          '"${equipment.name}"을(를) 삭제하시겠습니까?',
          style: TextStyle(
            fontSize: 15,
            color: AppTheme.grey700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              '취소',
              style: TextStyle(
                color: AppTheme.grey600,
                fontSize: 15,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${equipment.name}이(가) 삭제되었습니다'),
                  backgroundColor: AppTheme.grey900,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text(
              '삭제',
              style: TextStyle(
                color: AppTheme.grey900,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 장비 추가 처리
  void _handleAddEquipment(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('장비 추가 기능 (추후 구현)'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
