import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/work.dart';

/// 작업 시작 확인 Bottom Sheet
/// 파트너가 작업 시작 전 확인사항을 체크하고 작업을 시작하는 화면
class WorkStartConfirmationBottomSheet extends StatefulWidget {
  final Work work;
  final VoidCallback onConfirm;

  const WorkStartConfirmationBottomSheet({
    super.key,
    required this.work,
    required this.onConfirm,
  });

  @override
  State<WorkStartConfirmationBottomSheet> createState() =>
      _WorkStartConfirmationBottomSheetState();

  /// Bottom Sheet 표시 헬퍼 메서드
  static Future<void> show(
    BuildContext context, {
    required Work work,
    required VoidCallback onConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WorkStartConfirmationBottomSheet(
        work: work,
        onConfirm: onConfirm,
      ),
    );
  }
}

class _WorkStartConfirmationBottomSheetState
    extends State<WorkStartConfirmationBottomSheet> {
  // 체크박스 상태
  bool _checkLocation = false;
  bool _checkEquipment = false;
  bool _checkContact = false;

  /// 모든 항목 체크 여부
  bool get _allChecked => _checkLocation && _checkEquipment && _checkContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 헤더
            _buildHeader(),

            // 내용 (스크롤 가능)
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 작업 정보 카드
                    _buildWorkInfoCard(),
                    const SizedBox(height: 24),

                    // 체크리스트
                    _buildChecklist(),
                    const SizedBox(height: 20),

                    // 안내 메시지
                    _buildGuidanceMessage(),
                    const SizedBox(height: 20),

                    // 버튼
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 헤더
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            '작업 시작 확인',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: Icon(Icons.close, color: AppTheme.grey700),
            onPressed: () => Navigator.pop(context),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  /// 작업 정보 카드
  Widget _buildWorkInfoCard() {
    return Container(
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
          // 작업명
          Row(
            children: [
              Icon(Icons.assignment, size: 20, color: AppTheme.grey700),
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

          // 위치
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: AppTheme.grey600),
              const SizedBox(width: 6),
              Text(
                widget.work.location,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 날짜
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: AppTheme.grey600),
              const SizedBox(width: 6),
              Text(
                widget.work.dateRange,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 시급
          Row(
            children: [
              Icon(Icons.attach_money, size: 16, color: AppTheme.grey600),
              const SizedBox(width: 6),
              Text(
                '시급 ${widget.work.hourlyRate}만원',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 체크리스트
  Widget _buildChecklist() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '작업 시작 전 확인사항',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.white,
            border: Border.all(color: AppTheme.grey300, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // 항목 1
              _buildChecklistItem(
                value: _checkLocation,
                onChanged: (value) {
                  setState(() => _checkLocation = value ?? false);
                },
                title: '작업 위치 및 범위 확인',
                description: '작업 장소와 작업 범위를 정확히 파악했습니다',
              ),
              const SizedBox(height: 14),

              // 항목 2
              _buildChecklistItem(
                value: _checkEquipment,
                onChanged: (value) {
                  setState(() => _checkEquipment = value ?? false);
                },
                title: '장비 및 안전 점검 완료',
                description: '작업에 필요한 장비와 안전 장구를 확인했습니다',
              ),
              const SizedBox(height: 14),

              // 항목 3
              _buildChecklistItem(
                value: _checkContact,
                onChanged: (value) {
                  setState(() => _checkContact = value ?? false);
                },
                title: '농가와의 최종 연락 완료',
                description: '작업 시작 전 농가와 연락하여 확인했습니다',
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 체크리스트 항목
  Widget _buildChecklistItem({
    required bool value,
    required Function(bool?) onChanged,
    required String title,
    required String description,
    bool isLast = false,
  }) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: AppTheme.grey900,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 안내 메시지
  Widget _buildGuidanceMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey400, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: 18,
                color: AppTheme.grey700,
              ),
              const SizedBox(width: 6),
              Text(
                '작업 시작 후에는',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '• 작업 일지를 수시로 기록해주세요\n'
            '• 현장 사진을 첨부하면 신뢰도가 높아집니다\n'
            '• 작업 완료 시 검수 요청을 보낼 수 있습니다',
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.grey700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  /// 액션 버튼
  Widget _buildActionButtons() {
    return Row(
      children: [
        // 취소
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: AppTheme.grey300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              '취소',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // 작업 시작하기
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: _allChecked
                ? () {
                    Navigator.pop(context);
                    widget.onConfirm();
                  }
                : null,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: AppTheme.grey900,
              disabledBackgroundColor: AppTheme.grey300,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              '작업 시작하기',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: _allChecked ? AppTheme.white : AppTheme.grey500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
