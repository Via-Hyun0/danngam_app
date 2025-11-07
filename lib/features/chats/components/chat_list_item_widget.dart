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

  /// 역할 라벨
  String _getRoleLabel() {
    return chatRoom.role == 'farm' ? '농가' : '파트너';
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
        padding: const EdgeInsets.all(16),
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
                  // 작업 제목 + 신청자 수
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chatRoom.jobTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (chatRoom.applicantCount != null &&
                          chatRoom.applicantCount! > 0) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.grey900,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${chatRoom.applicantCount}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 위치
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: AppTheme.grey600,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        chatRoom.location,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 최근 메시지
                  Text(
                    chatRoom.lastMessage,
                    style: TextStyle(
                      fontSize: 14,
                      color: chatRoom.unread
                          ? AppTheme.grey900
                          : AppTheme.grey600,
                      fontWeight:
                          chatRoom.unread ? FontWeight.w500 : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // 시간 + 상태 라벨
                  Row(
                    children: [
                      Text(
                        chatRoom.lastMessageTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey500,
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

  /// 아이콘 컨테이너
  Widget _buildIconContainer() {
    return Stack(
      children: [
        // 카테고리 아이콘 배경
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppTheme.grey200,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getCategoryIcon(),
            size: 28,
            color: AppTheme.grey700,
          ),
        ),

        // 역할 배지 (우측 상단)
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: chatRoom.role == 'farm'
                  ? AppTheme.grey900
                  : AppTheme.grey700,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              _getRoleLabel(),
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: AppTheme.white,
              ),
            ),
          ),
        ),

        // 안읽음 표시 (우측 하단)
        if (chatRoom.unread)
          Positioned(
            bottom: 0,
            right: 0,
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
      ],
    );
  }
}
