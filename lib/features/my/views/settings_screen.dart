import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/my/views/dialogs/logout_confirmation_dialog.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';

/// 설정 화면
/// - 계정 정보 (읽기 전용)
/// - 앱 버전
/// - 로그아웃
/// - 회원탈퇴
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = DummyData.dummyCurrentUser;

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '설정',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 12),

          // 계정 정보 섹션
          _buildSection(
            title: '계정 정보',
            children: [
              _buildInfoItem(
                label: '이름',
                value: user.name,
              ),
              _buildInfoItem(
                label: '역할',
                value: user.roleLabel,
              ),
              _buildInfoItem(
                label: '가입일',
                value: '${user.joinedAt.year}.${user.joinedAt.month}.${user.joinedAt.day}',
                showDivider: false,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 앱 정보 섹션
          _buildSection(
            title: '앱 정보',
            children: [
              _buildInfoItem(
                label: '버전',
                value: '1.0.0 (Wireframe)',
                showDivider: false,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 계정 관리 섹션
          _buildSection(
            title: '계정 관리',
            children: [
              _buildActionItem(
                icon: Icons.logout,
                title: '로그아웃',
                onTap: () => _handleLogout(context),
              ),
              _buildActionItem(
                icon: Icons.delete_outline,
                title: '회원탈퇴',
                onTap: () => _handleWithdrawal(context),
                isDestructive: true,
                showDivider: false,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 섹션 빌더
  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      color: AppTheme.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey600,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  /// 정보 표시 항목
  Widget _buildInfoItem({
    required String label,
    required String value,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.grey700,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(height: 1, indent: 20, color: AppTheme.grey300),
      ],
    );
  }

  /// 액션 항목
  Widget _buildActionItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: isDestructive ? AppTheme.grey700 : AppTheme.grey700,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      color: isDestructive ? AppTheme.grey700 : AppTheme.grey900,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: AppTheme.grey500,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(height: 1, indent: 20, color: AppTheme.grey300),
      ],
    );
  }

  /// 로그아웃 처리
  void _handleLogout(BuildContext context) async {
    final result = await LogoutConfirmationDialog.show(context);

    if (result == true && context.mounted) {
      // 로그아웃 처리: Splash 화면으로 이동
      context.go('/splash');

      // 스낵바 표시
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('로그아웃 되었습니다'),
          backgroundColor: AppTheme.grey900,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  /// 회원탈퇴 처리
  void _handleWithdrawal(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('회원탈퇴 기능 (추후 구현)'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
