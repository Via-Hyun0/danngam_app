import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

class WorkStartDialog extends StatefulWidget {
  final String location;
  final String dateRange;
  final String clientName;
  final String hourlyRate;

  const WorkStartDialog({
    super.key,
    required this.location,
    required this.dateRange,
    required this.clientName,
    required this.hourlyRate,
  });

  @override
  State<WorkStartDialog> createState() => _WorkStartDialogState();
}

class _WorkStartDialogState extends State<WorkStartDialog> {
  final List<bool> checklist = [false, false, false];

  bool get allChecked => checklist.every((c) => c);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.white,
      title: const Text(
        '작업 시작',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppTheme.grey900,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '작업 정보',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.location_on, widget.location),
            _buildInfoRow(Icons.calendar_today, widget.dateRange),
            _buildInfoRow(Icons.person, '의뢰인: ${widget.clientName}'),
            _buildInfoRow(Icons.attach_money, '시급: ${widget.hourlyRate}만원/시간'),
            const SizedBox(height: 16),
            const Text(
              '작업 전 체크리스트',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              title: const Text(
                '작업 위치 및 범위 확인',
                style: TextStyle(fontSize: 14, color: AppTheme.grey900),
              ),
              value: checklist[0],
              onChanged: (value) => setState(() => checklist[0] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: AppTheme.grey900,
              checkColor: AppTheme.white,
            ),
            CheckboxListTile(
              title: const Text(
                '장비 및 도구 점검 완료',
                style: TextStyle(fontSize: 14, color: AppTheme.grey900),
              ),
              value: checklist[1],
              onChanged: (value) => setState(() => checklist[1] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: AppTheme.grey900,
              checkColor: AppTheme.white,
            ),
            CheckboxListTile(
              title: const Text(
                '안전 수칙 숙지',
                style: TextStyle(fontSize: 14, color: AppTheme.grey900),
              ),
              value: checklist[2],
              onChanged: (value) => setState(() => checklist[2] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: AppTheme.grey900,
              checkColor: AppTheme.white,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, size: 18, color: AppTheme.grey700),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '안내\n- 작업 일지를 꼼꼼히 기록\n- 현장 사진 첨부 권장\n- 작업 완료 후 검수 요청',
                      style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.grey700,
          ),
          child: const Text('취소'),
        ),
        ElevatedButton(
          onPressed: allChecked
              ? () => Navigator.pop(context, true)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: allChecked ? AppTheme.grey900 : AppTheme.grey400,
            foregroundColor: AppTheme.white,
            disabledBackgroundColor: AppTheme.grey400,
            disabledForegroundColor: AppTheme.grey600,
          ),
          child: const Text('시작하기'),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.grey600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: AppTheme.grey900),
            ),
          ),
        ],
      ),
    );
  }
}
