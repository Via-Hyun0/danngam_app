import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:danngam_app/features/equipment/views/equipment_registration_screen.dart';

class PartnersOnboardingDialog extends StatefulWidget {
  const PartnersOnboardingDialog({super.key});

  @override
  State<PartnersOnboardingDialog> createState() =>
      _PartnersOnboardingDialogState();
}

class _PartnersOnboardingDialogState extends State<PartnersOnboardingDialog> {
  bool _agreedToTerms = false;

  Future<void> _openTermsUrl() async {
    final url = Uri.parse('https://notion.so/danngam-partners-terms');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('링크를 열 수 없습니다')),
        );
      }
    }
  }

  void _onStart() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EquipmentRegistrationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 타이틀
            Text(
              '단감 파트너스',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[900],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // 혜택 1
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.grey[700]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '자유로운 스케줄 관리',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 혜택 2
            Row(
              children: [
                Icon(Icons.attach_money, color: Colors.grey[700]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '장비 활용으로 부수입',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 혜택 3
            Row(
              children: [
                Icon(Icons.star, color: Colors.grey[700]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '우수 파트너 혜택 제공',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 약관 동의
            CheckboxListTile(
              value: _agreedToTerms,
              onChanged: (value) {
                setState(() {
                  _agreedToTerms = value ?? false;
                });
              },
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: GestureDetector(
                onTap: _openTermsUrl,
                child: Text(
                  '파트너스 약관에 동의합니다',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 시작하기 버튼
            ElevatedButton(
              onPressed: _agreedToTerms ? _onStart : null,
              child: const Text('시작하기'),
            ),
          ],
        ),
      ),
    );
  }
}
