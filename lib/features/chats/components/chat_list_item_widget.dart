import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

class ChatListItemWidget extends StatelessWidget {
  final ChatRoom chatRoom;
  final VoidCallback onTap;

  const ChatListItemWidget({
    super.key,
    required this.chatRoom,
    required this.onTap,
  });

  /// 카테고리 아이콘 이름에서 IconData 생성
  IconData _getCategoryIcon() {
    switch (chatRoom.categoryIcon) {
      case 'agriculture':
        return Icons.agriculture;
      case 'pest_control':
        return Icons.pest_control;
      case 'grass':
        return Icons.grass;
      case 'local_shipping':
        return Icons.local_shipping;
      case 'yard':
        return Icons.yard;
      case 'construction':
        return Icons.construction;
      default:
        return Icons.work;
    }
  }

  /// 역할 아이콘
  IconData _getRoleIcon() {
    return chatRoom.role == 'farm' ? Icons.person : Icons.handyman;
  }

  /// 상태 라벨
  String _getStatusLabel() {
    switch (chatRoom.status) {
      case 'pending':
        return '대기';
      case 'in-progress':
        return '진행중';
      case 'completed':
        return '완료';
      case 'canceled':
        return '취소';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppTheme.grey300,
              width: 1,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 아이콘 컨테이너 (카테고리 + 역할 배지 + 안읽음 표시)
            _buildIconContainer(),
            const SizedBox(width: 12),

            // 채팅 정보
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1줄: 작업 제목 + 시간
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          chatRoom.jobTitle,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        chatRoom.lastMessageTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 2줄: 요약 (기간 · 위치 · 신청수)
                  _buildSummaryLine(),
                  const SizedBox(height: 8),

                  // 3줄: 최근 메시지 + 상태 라벨
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          chatRoom.lastMessage,
                          style: TextStyle(
                            fontSize: 13,
                            color: chatRoom.unread
                                ? AppTheme.grey900
                                : AppTheme.grey600,
                            fontWeight: chatRoom.unread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.grey200,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          _getStatusLabel(),
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.grey700,
                            fontWeight: FontWeight.w600,
                          ),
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
    );
  }

  /// 요약 라인 (기간 · 위치 · 신청수)
  Widget _buildSummaryLine() {
    List<String> parts = [];

    // 작업 기간
    if (chatRoom.workPeriod != null) {
      parts.add(chatRoom.workPeriod!);
    }

    // 위치
    parts.add(chatRoom.location);

    // 신청자 수 (pending + 농가일 때만)
    if (chatRoom.status == 'pending' &&
        chatRoom.role == 'farm' &&
        chatRoom.applicantCount != null &&
        chatRoom.applicantCount! > 0) {
      parts.add('신청 ${chatRoom.applicantCount}명');
    }

    return Text(
      parts.join(' · '),
      style: TextStyle(
        fontSize: 12,
        color: AppTheme.grey500,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  /// 아이콘 컨테이너
  Widget _buildIconContainer() {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        children: [
          // 카테고리 아이콘 배경
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.grey200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getCategoryIcon(),
              size: 28,
              color: AppTheme.grey700,
            ),
          ),

          // 안읽음 표시 (우상단)
          if (chatRoom.unread)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.white, width: 2),
                ),
              ),
            ),

          // 역할 배지 (우하단 원형)
          Positioned(
            bottom: -4,
            right: -4,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppTheme.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getRoleIcon(),
                  size: 11,
                  color: AppTheme.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
