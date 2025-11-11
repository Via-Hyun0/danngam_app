import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/application.dart';

/// 신청자 리스트 아이템 (Expansion 패턴)
/// 기본: 요약 정보 (이름, 평점, 거리)
/// 확장: 상세 정보 (장비, 메시지, 리뷰, 액션 버튼)
class ApplicationListItemWidget extends StatefulWidget {
  final Application application;
  final VoidCallback onReject;
  final VoidCallback onAccept;

  const ApplicationListItemWidget({
    super.key,
    required this.application,
    required this.onReject,
    required this.onAccept,
  });

  @override
  State<ApplicationListItemWidget> createState() =>
      _ApplicationListItemWidgetState();
}

class _ApplicationListItemWidgetState extends State<ApplicationListItemWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 기본 정보 (항상 표시)
          _buildBasicInfo(),

          // 확장 내용 (조건부)
          if (_isExpanded) _buildExpandedContent(),
        ],
      ),
    );
  }

  /// 기본 정보 (Collapsed)
  Widget _buildBasicInfo() {
    return InkWell(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // 아바타
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.grey200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                size: 24,
                color: AppTheme.grey700,
              ),
            ),
            const SizedBox(width: 12),

            // 정보
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 이름 + 평점
                  Row(
                    children: [
                      Text(
                        widget.application.partnerName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '⭐ ${widget.application.rating.toStringAsFixed(1)}',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _isExpanded ? Icons.expand_less : Icons.expand_more,
                        size: 24,
                        color: AppTheme.grey600,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 완료 건수 + 거리
                  Text(
                    '완료 ${widget.application.completedCount}건 · ${widget.application.distance}km',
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
      ),
    );
  }

  /// 확장 내용 (Expanded)
  Widget _buildExpandedContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: AppTheme.grey300, height: 1),
          const SizedBox(height: 16),

          // 보유 장비
          _buildEquipmentSection(),
          const SizedBox(height: 16),

          // 파트너 메시지
          if (widget.application.message.isNotEmpty) ...[
            _buildMessageSection(),
            const SizedBox(height: 16),
          ],

          // 최근 리뷰
          _buildReviewSection(),
          const SizedBox(height: 16),

          // 프로필 보기 버튼
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _navigateToProfile,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: AppTheme.grey300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                '프로필 보기',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 액션 버튼
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onReject,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: AppTheme.grey300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '거절하기',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onAccept,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    backgroundColor: AppTheme.grey900,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '선택하기',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.white,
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

  /// 보유 장비 섹션
  Widget _buildEquipmentSection() {
    final equipment = widget.application.equipment;
    if (equipment.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '보유 장비',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),

        // 첫 번째 장비만 표시
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            border: Border.all(color: AppTheme.grey300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.grey300),
                ),
                child: Icon(
                  Icons.agriculture,
                  size: 28,
                  color: AppTheme.grey700,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      equipment.first.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${equipment.first.manufacturer} · ${equipment.first.model}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey600,
                      ),
                    ),
                    Text(
                      '${equipment.first.year}년',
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
        ),

        // 더보기 버튼 (2개 이상일 경우)
        if (equipment.length > 1)
          TextButton(
            onPressed: () {
              // TODO: 장비 전체 보기 (Bottom Sheet 또는 다이얼로그)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('장비 전체 보기 (구현 예정)'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Text(
              '+ ${equipment.length - 1}개 더보기',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
          ),
      ],
    );
  }

  /// 파트너 메시지 섹션
  Widget _buildMessageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '파트너 메시지',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            border: Border(
              left: BorderSide(color: AppTheme.grey700, width: 3),
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            widget.application.message,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.grey900,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  /// 최근 리뷰 섹션
  Widget _buildReviewSection() {
    final reviews = widget.application.reviewSnippets;
    if (reviews.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '최근 리뷰',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            TextButton(
              onPressed: _navigateToProfile,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                '전체보기 →',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // 최대 2개 리뷰
        ...reviews.take(2).map((review) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                border: Border.all(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '⭐ ${widget.application.rating.toStringAsFixed(1)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    review,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey900,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  /// 프로필로 이동
  void _navigateToProfile() {
    context.pushNamed(
      'user-profile',
      pathParameters: {'userId': widget.application.partnerId},
    );
  }
}
