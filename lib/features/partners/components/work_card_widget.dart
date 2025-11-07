import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/partners/views/dialogs/work_start_dialog.dart';
import 'package:danngam_app/features/partners/views/work_log_bottom_sheet.dart';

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
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            Row(
              children: [
                Icon(
                  _getWorkIcon(_work.title),
                  size: 20,
                  color: AppTheme.grey700,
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
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(_work.location,
                    style:
                        const TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(_work.dateRange,
                    style:
                        const TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.person, size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(_work.partnerName,
                    style:
                        const TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, color: AppTheme.grey200),
            const SizedBox(height: 12),
            Row(
              children: _buildActionButtons(context),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActionButtons(BuildContext context) {
    if (_work.role == 'farm') {
      return [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              // TODO: Navigate to work log view screen
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.grey900,
              side: const BorderSide(color: AppTheme.grey300),
            ),
            child: const Text('작업 기록 보기'),
          ),
        ),
      ];
    } else {
      if (_work.status == 'today') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                final result = await showDialog<bool>(
                  context: context,
                  builder: (context) => WorkStartDialog(
                    location: _work.location,
                    dateRange: _work.dateRange,
                    clientName: _work.partnerName,
                    hourlyRate: '${_work.hourlyRate}',
                  ),
                );

                if (!mounted) return;

                if (result == true) {
                  setState(() {
                    _work = _work.copyWith(status: 'in-progress');
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('작업이 시작되었습니다')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
              ),
              child: const Text('작업 시작하기'),
            ),
          ),
        ];
      } else if (_work.status == 'in-progress') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => WorkLogBottomSheet(
                    workId: _work.id,
                    workTitle: _work.title,
                    location: _work.location,
                    currentProgress: _work.progress,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
              ),
              child: const Text('작업 기록하기'),
            ),
          ),
        ];
      } else if (_work.status == 'inspection') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey200,
                foregroundColor: AppTheme.grey600,
                disabledBackgroundColor: AppTheme.grey200,
                disabledForegroundColor: AppTheme.grey600,
              ),
              child: const Text('검수 중'),
            ),
          ),
        ];
      }
    }
    return [];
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
