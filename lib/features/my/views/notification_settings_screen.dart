import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 알림 설정 화면
/// Wireframe 단계: 로컬 state만 저장
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _allNotifications = true;
  bool _interestNotification = true;
  bool _chatNotification = true;
  bool _workNotification = true;
  bool _reviewNotification = true;
  bool _marketingNotification = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '알림 설정',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        children: [
          // 전체 알림
          SwitchListTile(
            value: _allNotifications,
            onChanged: (value) {
              setState(() {
                _allNotifications = value;
                // 전체 알림 off 시 모든 하위 알림도 off
                if (!value) {
                  _interestNotification = false;
                  _chatNotification = false;
                  _workNotification = false;
                  _reviewNotification = false;
                  _marketingNotification = false;
                }
              });
            },
            title: Text(
              '전체 알림',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            subtitle: Text(
              '모든 푸시 알림 수신',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.grey600,
              ),
            ),
            activeColor: AppTheme.grey900,
          ),
          Divider(height: 1, color: AppTheme.grey300),

          // 하위 알림 설정들
          _buildNotificationItem(
            title: '작업 관심 알림',
            subtitle: '관심 표시 받은 경우',
            value: _interestNotification,
            onChanged: _allNotifications
                ? (value) => setState(() => _interestNotification = value)
                : null,
          ),
          _buildNotificationItem(
            title: '채팅 메시지 알림',
            subtitle: '새로운 메시지를 받은 경우',
            value: _chatNotification,
            onChanged: _allNotifications
                ? (value) => setState(() => _chatNotification = value)
                : null,
          ),
          _buildNotificationItem(
            title: '작업 시작/완료 알림',
            subtitle: '작업 시작 및 완료 시',
            value: _workNotification,
            onChanged: _allNotifications
                ? (value) => setState(() => _workNotification = value)
                : null,
          ),
          _buildNotificationItem(
            title: '리뷰 알림',
            subtitle: '새로운 리뷰를 받은 경우',
            value: _reviewNotification,
            onChanged: _allNotifications
                ? (value) => setState(() => _reviewNotification = value)
                : null,
          ),

          const SizedBox(height: 12),
          Divider(height: 1, color: AppTheme.grey300, thickness: 8),
          const SizedBox(height: 12),

          // 마케팅 알림 (독립적)
          _buildNotificationItem(
            title: '마케팅 정보 수신',
            subtitle: '이벤트, 프로모션 등',
            value: _marketingNotification,
            onChanged: (value) => setState(() => _marketingNotification = value),
            showDivider: false,
          ),

          const SizedBox(height: 24),

          // 안내 문구
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '※ 중요한 알림 (결제, 보안 등)은 알림 설정과 관계없이 발송됩니다.',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.grey600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 알림 항목 빌더
  Widget _buildNotificationItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool>? onChanged,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        SwitchListTile(
          value: value,
          onChanged: onChanged,
          title: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              color: onChanged == null ? AppTheme.grey500 : AppTheme.grey900,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: onChanged == null ? AppTheme.grey400 : AppTheme.grey600,
            ),
          ),
          activeColor: AppTheme.grey900,
        ),
        if (showDivider) Divider(height: 1, color: AppTheme.grey300),
      ],
    );
  }
}
