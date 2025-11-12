import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/features/chats/components/application_list_item_widget.dart';

/// 신청 리스트 위젯
/// 세로 스크롤 방식으로 여러 신청자를 표시
/// 각 신청자는 Expansion 패턴으로 펼침/접힘 가능
class ApplicationListWidget extends StatelessWidget {
  final List<Application> applications;
  final Function(Application) onReject;
  final Function(Application) onAccept;

  const ApplicationListWidget({
    super.key,
    required this.applications,
    required this.onReject,
    required this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: applications.length + 1,
      itemBuilder: (context, index) {
        // 첫 번째 아이템: 헤더
        if (index == 0) {
          return _buildHeader();
        }

        // 나머지: 신청자 카드
        final application = applications[index - 1];
        return ApplicationListItemWidget(
          application: application,
          onReject: () => onReject(application),
          onAccept: () => onAccept(application),
        );
      },
    );
  }

  /// 헤더 위젯
  Widget _buildHeader() {
    return Container(
      color: AppTheme.grey100,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            Icons.notifications,
            size: 20,
            color: AppTheme.grey700,
          ),
          const SizedBox(width: 8),
          Text(
            '작업 신청 도착',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppTheme.grey900,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '신청 ${applications.length}명',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
