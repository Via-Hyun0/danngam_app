import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 로그아웃 확인 다이얼로그
class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => const LogoutConfirmationDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: Text(
        '로그아웃',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppTheme.grey900,
        ),
      ),
      content: Text(
        '정말 로그아웃 하시겠습니까?',
        style: TextStyle(
          fontSize: 14,
          color: AppTheme.grey700,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.grey700,
          ),
          child: const Text('취소'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.grey900,
            foregroundColor: AppTheme.white,
            elevation: 0,
          ),
          child: const Text('로그아웃'),
        ),
      ],
    );
  }
}
