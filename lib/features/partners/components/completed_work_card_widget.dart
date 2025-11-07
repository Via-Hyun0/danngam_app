import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:intl/intl.dart';

/// 완료된 작업 카드 위젯
/// HTML 참고: docs/html/danngam-app-작업.html "완료" 탭
/// - Role badge + title (inline)
/// - Inline 메타 정보 (Material Icons, 점으로 구분)
/// - 작업 요약 섹션 (작업 시간 / 일지 / 비용or수익)
/// - 단일 "작업 상세" 버튼
class CompletedWorkCardWidget extends StatelessWidget {
  final Work work;
  final VoidCallback? onDetailTap;

  const CompletedWorkCardWidget({
    super.key,
    required this.work,
    this.onDetailTap,
  });

  @override
  Widget build(BuildContext context) {
    // 역할별 badge 스타일
    final bool isFarmer = work.role == 'farm';
    final Color badgeBgColor = isFarmer ? AppTheme.grey200 : AppTheme.grey300;
    final Color badgeTextColor = isFarmer ? AppTheme.grey800 : AppTheme.grey900;
    final String badgeLabel = isFarmer ? '농가' : '파트너';

    // 비용/수익 레이블
    final String amountLabel = isFarmer ? '비용' : '수익';

    // 금액 포맷팅
    final formattedAmount = NumberFormat('#,###').format(work.totalCost * 10000);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppTheme.grey300, width: 1.5),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Role badge + Title (inline)
            Row(
              children: [
                // Role badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: badgeBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badgeLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: badgeTextColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Title
                Expanded(
                  child: Text(
                    work.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // 2. Inline 메타 정보 (Material Icons, 점으로 구분)
            Wrap(
              spacing: 6,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // Location
                Icon(Icons.location_on_outlined, size: 14, color: AppTheme.grey600),
                Text(
                  work.location,
                  style: TextStyle(fontSize: 12, color: AppTheme.grey600),
                ),

                // Dot separator
                Text('·', style: TextStyle(fontSize: 12, color: AppTheme.grey500)),

                // Date range
                Icon(Icons.calendar_today_outlined, size: 14, color: AppTheme.grey600),
                Text(
                  work.dateRange,
                  style: TextStyle(fontSize: 12, color: AppTheme.grey600),
                ),

                // Dot separator
                Text('·', style: TextStyle(fontSize: 12, color: AppTheme.grey500)),

                // Partner name
                Icon(Icons.person_outline, size: 14, color: AppTheme.grey600),
                Text(
                  work.partnerName,
                  style: TextStyle(fontSize: 12, color: AppTheme.grey600),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Divider
            Divider(height: 1, color: AppTheme.grey300),
            const SizedBox(height: 12),

            // 3. 작업 요약 섹션 (3개 메트릭)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // 작업 시간
                _buildSummaryItem(
                  label: '작업 시간',
                  value: '${work.totalHours.toStringAsFixed(1)}시간',
                ),

                // 구분선
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.grey300,
                ),

                // 일지
                _buildSummaryItem(
                  label: '일지',
                  value: '${work.logCount}건',
                ),

                // 구분선
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.grey300,
                ),

                // 비용/수익
                _buildSummaryItem(
                  label: amountLabel,
                  value: '₩$formattedAmount',
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Divider
            Divider(height: 1, color: AppTheme.grey300),
            const SizedBox(height: 12),

            // 4. "작업 상세" 버튼
            SizedBox(
              width: double.infinity,
              height: 40,
              child: OutlinedButton(
                onPressed: onDetailTap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.grey700,
                  side: BorderSide(color: AppTheme.grey300, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '작업 상세',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 작업 요약 항목 빌더
  Widget _buildSummaryItem({
    required String label,
    required String value,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: AppTheme.grey600,
          ),
        ),
        const SizedBox(height: 2),

        // Value
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),
      ],
    );
  }
}
