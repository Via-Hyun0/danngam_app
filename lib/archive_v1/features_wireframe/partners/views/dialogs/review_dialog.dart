import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/shared/models/review.dart';

/// 후기 작성 다이얼로그
/// 농가가 작업 완료 후 파트너에 대한 평가를 남기는 Dialog
class ReviewDialog extends StatefulWidget {
  final Work work;
  final VoidCallback? onSubmit;

  const ReviewDialog({
    super.key,
    required this.work,
    this.onSubmit,
  });

  /// 다이얼로그 표시
  static Future<bool?> show(
    BuildContext context, {
    required Work work,
    VoidCallback? onSubmit,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => ReviewDialog(
        work: work,
        onSubmit: onSubmit,
      ),
    );
  }

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  int _rating = 5; // 기본값 5점
  final TextEditingController _commentController = TextEditingController();
  final Set<String> _selectedTags = {}; // 선택된 태그들

  // 선택 가능한 태그 목록
  static const List<String> _availableTags = [
    '시간을 잘 지켜요',
    '친절해요',
    '꼼꼼해요',
    '작업이 깔끔해요',
    '소통이 원활해요',
    '다음에 또 요청할게요',
  ];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  /// 평가 제출
  void _submitReview() {
    final comment = _commentController.text.trim();

    if (comment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('한 줄 평가를 입력해주세요'),
          backgroundColor: AppTheme.grey700,
        ),
      );
      return;
    }

    if (comment.length > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('한 줄 평가는 100자 이하로 입력해주세요'),
          backgroundColor: AppTheme.grey700,
        ),
      );
      return;
    }

    // Review 객체 생성
    final review = Review(
      id: 'review_${DateTime.now().millisecondsSinceEpoch}',
      workId: widget.work.id,
      reviewerId: DummyData.dummyCurrentUser.id,
      revieweeId: _getPartnerId(),
      rating: _rating,
      comment: comment,
      tags: _selectedTags.toList(),
      createdAt: DateTime.now(),
    );

    // 더미 데이터에 추가 (리스트가 없으면 생성)
    // 실제로는 DummyData.dummyReviews가 static final List<Review>이어야 함
    // 지금은 임시로 로깅만 수행
    debugPrint('Review created: ${review.id}, Rating: ${review.rating}, Tags: ${review.tags}');

    // 파트너의 User.rating 업데이트 (더미)
    // 실제로는 User 모델이 mutable이 아니므로 여기서는 시뮬레이션만
    _updatePartnerRating();

    // Dialog 닫기
    Navigator.of(context).pop(true);

    // 콜백 실행
    widget.onSubmit?.call();

    // 성공 메시지
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('평가가 제출되었습니다'),
        backgroundColor: AppTheme.grey900,
      ),
    );
  }

  /// 파트너 ID 가져오기 (더미)
  String _getPartnerId() {
    // 실제로는 Work 모델에 partnerId가 있어야 하지만
    // 현재는 partnerName만 있으므로 임시 ID 반환
    return 'partner_${widget.work.partnerName}';
  }

  /// 파트너 평점 업데이트 (더미)
  void _updatePartnerRating() {
    // 실제로는 User 리스트에서 찾아서 rating 업데이트
    // 현재는 로깅만 수행
    debugPrint('Partner rating updated for: ${widget.work.partnerName}');
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.grey100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.rate_review,
                    size: 32,
                    color: AppTheme.grey700,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Center(
                child: Text(
                  '${widget.work.partnerName} 님에 대한 평가',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 별점 선택
              Center(
                child: Column(
                  children: [
                    Text(
                      '별점',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.grey700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        final starValue = index + 1;
                        return IconButton(
                          onPressed: () {
                            setState(() {
                              _rating = starValue;
                            });
                          },
                          icon: Icon(
                            starValue <= _rating
                                ? Icons.star
                                : Icons.star_border,
                            size: 36,
                            color: AppTheme.grey900,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          constraints: const BoxConstraints(),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 태그 선택
              Text(
                '어떤 점이 좋았나요? (선택)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.grey700,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableTags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return InkWell(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedTags.remove(tag);
                        } else {
                          _selectedTags.add(tag);
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.grey900 : AppTheme.grey100,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? AppTheme.white : AppTheme.grey700,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // 한 줄 평가 입력
              Text(
                '한 줄 평가',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.grey700,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _commentController,
                maxLines: 3,
                maxLength: 100,
                decoration: InputDecoration(
                  hintText: '작업자에 대한 평가를 입력해주세요',
                  hintStyle: TextStyle(
                    color: AppTheme.grey500,
                  ),
                  counterStyle: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey500,
                  ),
                ),
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(height: 24),

              // Buttons
              Row(
                children: [
                  // 취소 버튼
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: AppTheme.grey400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        '취소',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // 제출하기 버튼
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitReview,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: AppTheme.grey900,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        '제출하기',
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
        ),
      ),
    );
  }
}
