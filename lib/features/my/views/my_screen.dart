import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';

/// MY 화면 (Wireframe 수준)
/// 시안 없음 - 최소 기능만 구현
class MyScreen extends StatelessWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = DummyData.dummyCurrentUser;

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        title: Text(
          'MY',
          style: TextStyle(
            color: AppTheme.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: AppTheme.grey800),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 프로필 섹션
            _buildProfileSection(user),

            const SizedBox(height: 12),

            // 통계 섹션
            _buildStatsSection(user),

            const SizedBox(height: 12),

            // 메뉴 섹션
            _buildMenuSection(context, user),

            const SizedBox(height: 12),

            // Copyright 섹션
            _buildCopyrightSection(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// Copyright 섹션
  Widget _buildCopyrightSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Text(
            '© ${DateTime.now().year} Danngam',
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.grey500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'All rights reserved.',
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.grey500,
            ),
          ),
        ],
      ),
    );
  }

  /// 프로필 섹션
  Widget _buildProfileSection(user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        children: [
          // 프로필 아이콘
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.grey300,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              size: 48,
              color: AppTheme.grey600,
            ),
          ),

          const SizedBox(height: 16),

          // 이름
          Text(
            user.name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),

          const SizedBox(height: 8),

          // 역할 배지
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.grey200,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              user.roleLabel,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 가입일
          Text(
            '가입일: ${DateFormat('yyyy.MM.dd').format(user.joinedAt)}',
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  /// 통계 섹션
  Widget _buildStatsSection(user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // 완료한 작업
          _buildStatItem(
            icon: Icons.check_circle_outline,
            label: '완료한 작업',
            value: '${user.completedCount}건',
          ),

          // 구분선
          Container(
            width: 1,
            height: 40,
            color: AppTheme.grey300,
          ),

          // 평점
          _buildStatItem(
            icon: Icons.star_outline,
            label: '평점',
            value: '${user.rating}',
          ),

          // 구분선
          Container(
            width: 1,
            height: 40,
            color: AppTheme.grey300,
          ),

          // 받은 리뷰
          _buildStatItem(
            icon: Icons.rate_review_outlined,
            label: '받은 리뷰',
            value: '${user.completedCount}개',
          ),
        ],
      ),
    );
  }

  /// 통계 항목
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 28, color: AppTheme.grey700),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.grey600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
      ],
    );
  }

  /// 메뉴 섹션
  Widget _buildMenuSection(BuildContext context, user) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        children: [
          _buildMenuItem(
            context: context,
            icon: Icons.person_outline,
            title: '프로필 수정',
            onTap: () => context.push('/profile-edit'),
          ),

          _buildMenuItem(
            context: context,
            icon: Icons.work_history_outlined,
            title: '작업 이력',
            onTap: () => context.push('/work-history'),
          ),

          // 장비 관리 (파트너만)
          if (user.role == 'partner')
            _buildMenuItem(
              context: context,
              icon: Icons.agriculture_outlined,
              title: '장비 관리',
              onTap: () => context.push('/equipment-management'),
            ),

          _buildMenuItem(
            context: context,
            icon: Icons.notifications_outlined,
            title: '알림 설정',
            onTap: () => context.push('/notification-settings'),
          ),
        ],
      ),
    );
  }

  /// 메뉴 항목
  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppTheme.grey300, width: 0.5),
          ),
        ),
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
    );
  }
}
