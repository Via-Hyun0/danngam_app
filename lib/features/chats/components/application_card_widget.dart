import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/chats/views/equipment_detail_bottom_sheet.dart';

class ApplicationCardWidget extends StatelessWidget {
  final Application application;
  final VoidCallback onReject;
  final VoidCallback onAccept;

  const ApplicationCardWidget({
    super.key,
    required this.application,
    required this.onReject,
    required this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border.all(color: AppTheme.grey300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 프로필 섹션
          _buildProfileSection(),
          const SizedBox(height: 12),

          // 장비 섹션
          if (application.equipment.isNotEmpty) ...[
            _buildEquipmentSection(),
            const SizedBox(height: 12),
          ],

          // 파트너 메시지
          _buildMessageSection(),
          const SizedBox(height: 12),

          // 리뷰 스니펫
          if (application.reviewSnippets.isNotEmpty) ...[
            _buildReviewSection(),
            const SizedBox(height: 12),
          ],

          // 액션 버튼
          _buildActionButtons(),
        ],
      ),
    );
  }

  /// 프로필 섹션
  Widget _buildProfileSection() {
    return Builder(
      builder: (context) => InkWell(
        onTap: () {
          // 타인 프로필 화면으로 이동
          context.pushNamed('user-profile', pathParameters: {
            'userId': application.partnerId,
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              // 프로필 아이콘
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.grey300,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person,
                  size: 28,
                  color: AppTheme.grey600,
                ),
              ),
              const SizedBox(width: 12),

              // 이름, 별점, 완료 건수, 거리
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 이름
                    Row(
                      children: [
                        Text(
                          application.partnerName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: AppTheme.grey600,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // 별점, 완료 건수, 거리
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: AppTheme.grey700),
                        const SizedBox(width: 2),
                        Text(
                          '${application.rating}',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '완료 ${application.completedCount}건',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.location_on, size: 14, color: AppTheme.grey600),
                        const SizedBox(width: 2),
                        Text(
                          '${application.distance}km',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 장비 섹션
  Widget _buildEquipmentSection() {
    return Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '보유 장비',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey700,
            ),
          ),
          const SizedBox(height: 6),
          ...application.equipment.map((equipment) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: InkWell(
                onTap: () {
                  // 장비 상세 정보 Bottom Sheet 표시
                  EquipmentDetailBottomSheet.show(context, equipment);
                },
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                  child: Row(
                    children: [
                      Icon(Icons.build, size: 14, color: AppTheme.grey600),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${equipment.name} (${equipment.manufacturer} ${equipment.model}, ${equipment.year}년)',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey700,
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.dotted,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.info_outline,
                        size: 14,
                        color: AppTheme.grey500,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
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
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            application.message,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.grey800,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  /// 리뷰 섹션
  Widget _buildReviewSection() {
    // 최대 2개만 표시
    final reviews = application.reviewSnippets.take(2).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '최근 리뷰',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(height: 6),
        ...reviews.map((review) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.format_quote,
                    size: 14,
                    color: AppTheme.grey600,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    review,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey700,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  /// 액션 버튼
  Widget _buildActionButtons() {
    return Row(
      children: [
        // 거절 버튼
        Expanded(
          child: OutlinedButton(
            onPressed: onReject,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              side: BorderSide(color: AppTheme.grey400),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              '거절',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),

        // 선택 버튼
        Expanded(
          child: ElevatedButton(
            onPressed: onAccept,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              backgroundColor: AppTheme.grey900,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              '선택',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
