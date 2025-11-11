import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:intl/intl.dart';

class WorkCard extends StatefulWidget {
  final Work work;

  const WorkCard({
    super.key,
    required this.work,
  });

  @override
  State<WorkCard> createState() => _WorkCardState();
}

class _WorkCardState extends State<WorkCard> {
  late Work _work;

  @override
  void initState() {
    super.initState();
    _work = widget.work;
  }

  @override
  Widget build(BuildContext context) {
    // 완료 상태일 때 다른 레이아웃 사용
    if (_work.status == 'completed') {
      return _buildCompletedCard(context);
    }
    return _buildInProgressCard(context);
  }

  // 진행중 카드 (Today, D-X, 진행중, 검수 요청됨)
  Widget _buildInProgressCard(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: AppTheme.grey300,
          width: 1.5,
        ),
      ),
      child: InkWell(
        onTap: () {
          context.pushNamed(
            'work-detail',
            pathParameters: {'workId': _work.id},
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 배지 (역할 + 상태)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _work.role == 'farm'
                          ? AppTheme.grey200
                          : AppTheme.grey100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _work.role == 'farm' ? '농가' : '파트너',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(_work.status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getStatusLabel(_work.status),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // 작업 제목
              Row(
                children: [
                  Icon(
                    _getWorkIcon(_work.title),
                    size: 18,
                    color: AppTheme.grey700,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _work.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // 메타 정보 (가로 배치)
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  _buildMetaItem(Icons.location_on, _work.location),
                  _buildMetaItem(Icons.calendar_today, _work.dateRange),
                  _buildMetaItem(
                    Icons.person,
                    _work.role == 'farm'
                        ? '파트너: ${_work.partnerName}'
                        : '의뢰인: ${_work.partnerName}',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 완료 카드
  Widget _buildCompletedCard(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: AppTheme.grey300,
          width: 1.5,
        ),
      ),
      child: InkWell(
        onTap: () {
          context.pushNamed(
            'work-detail',
            pathParameters: {'workId': _work.id},
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 헤더 (역할 배지 + 제목)
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _work.role == 'farm'
                          ? AppTheme.grey200
                          : AppTheme.grey100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _work.role == 'farm' ? '농가' : '파트너',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _work.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // 메타 정보 (가로 배치)
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  _buildMetaItem(Icons.location_on, _work.location),
                  _buildMetaItem(Icons.calendar_today, _work.dateRange),
                  _buildMetaItem(
                    Icons.person,
                    _work.role == 'farm'
                        ? '파트너: ${_work.partnerName}'
                        : '의뢰인: ${_work.partnerName}',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: AppTheme.grey200),
              const SizedBox(height: 12),
              // 작업 요약 (3열)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSummaryColumn(
                    label: '작업 시간',
                    value: '${_work.totalHours.toStringAsFixed(1)}h',
                  ),
                  Container(
                    width: 1,
                    height: 30,
                    color: AppTheme.grey300,
                  ),
                  _buildSummaryColumn(
                    label: '일지',
                    value: '${_work.logCount}건',
                  ),
                  Container(
                    width: 1,
                    height: 30,
                    color: AppTheme.grey300,
                  ),
                  _buildSummaryColumn(
                    label: _work.role == 'farm' ? '비용' : '수익',
                    value: _formatCurrency(_work.totalCost),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppTheme.grey600),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppTheme.grey700,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryColumn({required String label, required String value}) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.grey600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(int amount) {
    final formatter = NumberFormat('#,###');
    return '${formatter.format(amount)}만원';
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'today':
        return AppTheme.grey800;
      case 'scheduled':
        return AppTheme.grey300;
      case 'in-progress':
        return AppTheme.grey700;
      case 'inspection':
        return AppTheme.grey400;
      case 'completed':
        return AppTheme.grey200;
      default:
        return AppTheme.grey300;
    }
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'today':
        return 'Today';
      case 'scheduled':
        return 'D-${_calculateDday()}';
      case 'in-progress':
        return '진행중';
      case 'inspection':
        return '검수 요청됨';
      case 'completed':
        return '완료';
      default:
        return '';
    }
  }

  int _calculateDday() {
    return 4;
  }

  IconData _getWorkIcon(String title) {
    if (title.contains('경운') || title.contains('정지')) {
      return Icons.agriculture;
    } else if (title.contains('파종') || title.contains('이식')) {
      return Icons.eco;
    } else if (title.contains('방제') || title.contains('시비')) {
      return Icons.cloud;
    } else if (title.contains('재배') || title.contains('관리')) {
      return Icons.spa;
    } else if (title.contains('수확') || title.contains('운반')) {
      return Icons.local_shipping;
    } else {
      return Icons.build;
    }
  }
}
