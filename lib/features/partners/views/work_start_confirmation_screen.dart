import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:intl/intl.dart';

/// 작업 시작 확인 화면
/// HTML 참고: docs/html/danngam-app-작업.html startWork() modal
/// - 작업 정보 카드 (오렌지 배경)
/// - 3개 체크리스트 (필수)
/// - 안내 배너 (파란 배경)
/// - 취소/시작하기 버튼
class WorkStartConfirmationScreen extends StatefulWidget {
  final Work work;

  const WorkStartConfirmationScreen({
    super.key,
    required this.work,
  });

  @override
  State<WorkStartConfirmationScreen> createState() =>
      _WorkStartConfirmationScreenState();
}

class _WorkStartConfirmationScreenState
    extends State<WorkStartConfirmationScreen> {
  bool _check1 = false; // 작업 위치 및 범위 확인
  bool _check2 = false; // 장비 및 도구 점검 완료
  bool _check3 = false; // 안전 수칙 숙지

  bool get _allChecked => _check1 && _check2 && _check3;

  void _confirmStart() {
    if (!_allChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('모든 확인사항을 체크해주세요'),
          backgroundColor: AppTheme.grey900,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    // 작업 시작 확인 → 이전 화면으로 돌아가며 true 반환
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final formattedHourlyRate = NumberFormat('#,###').format(widget.work.hourlyRate * 10000);

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '작업 시작 확인',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. 작업 정보 카드 (오렌지 배경 → Grayscale: 밝은 회색)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  border: Border.all(color: AppTheme.grey400, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Row(
                      children: [
                        Icon(Icons.assignment_outlined, size: 20, color: AppTheme.grey800),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.work.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Meta information
                    _buildInfoRow(Icons.location_on_outlined, widget.work.location),
                    const SizedBox(height: 6),
                    _buildInfoRow(Icons.calendar_today_outlined, widget.work.dateRange),
                    const SizedBox(height: 6),
                    _buildInfoRow(Icons.person_outline, '의뢰인: ${widget.work.partnerName}'),
                    const SizedBox(height: 6),
                    _buildInfoRow(Icons.payments_outlined, '시급: ₩$formattedHourlyRate'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 2. 체크리스트 섹션
              Text(
                '작업 시작 전 확인사항',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(height: 12),

              // Checklist items
              _buildChecklistItem(
                value: _check1,
                onChanged: (value) => setState(() => _check1 = value ?? false),
                title: '작업 위치 및 범위 확인',
                subtitle: '작업 장소와 작업 범위를 정확히 파악했습니다',
              ),
              const SizedBox(height: 8),
              _buildChecklistItem(
                value: _check2,
                onChanged: (value) => setState(() => _check2 = value ?? false),
                title: '장비 및 도구 점검 완료',
                subtitle: '필요한 장비와 도구가 정상 작동합니다',
              ),
              const SizedBox(height: 8),
              _buildChecklistItem(
                value: _check3,
                onChanged: (value) => setState(() => _check3 = value ?? false),
                title: '안전 수칙 숙지',
                subtitle: '작업 안전 수칙을 숙지하고 준수하겠습니다',
              ),
              const SizedBox(height: 24),

              // 3. 안내 배너 (파란 배경 → Grayscale: 밝은 회색)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.grey200,
                  border: Border.all(color: AppTheme.grey400, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, size: 18, color: AppTheme.grey800),
                        const SizedBox(width: 8),
                        Text(
                          '작업 시작 후에는',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.grey900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildInfoBullet('작업 일지를 수시로 기록해주세요'),
                    _buildInfoBullet('현장 사진을 첨부하면 신뢰도가 높아집니다'),
                    _buildInfoBullet('작업 완료 시 검수 요청을 보낼 수 있습니다'),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // 4. 버튼 (취소 / 작업 시작하기)
              Row(
                children: [
                  // 취소 버튼
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.grey700,
                        side: BorderSide(color: AppTheme.grey300, width: 1.5),
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        '취소',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // 작업 시작하기 버튼
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _allChecked ? _confirmStart : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _allChecked ? AppTheme.grey900 : AppTheme.grey400,
                        foregroundColor: AppTheme.white,
                        elevation: 0,
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        disabledBackgroundColor: AppTheme.grey400,
                        disabledForegroundColor: AppTheme.grey600,
                      ),
                      child: const Text(
                        '작업 시작하기',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  /// 작업 정보 행 빌더
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.grey700),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey800,
            ),
          ),
        ),
      ],
    );
  }

  /// 체크리스트 항목 빌더
  Widget _buildChecklistItem({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String title,
    required String subtitle,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.grey300, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.grey900,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey900,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.grey600,
          ),
        ),
      ),
    );
  }

  /// 안내 배너 bullet 항목
  Widget _buildInfoBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.grey800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
