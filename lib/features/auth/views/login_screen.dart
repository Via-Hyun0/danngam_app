import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 로그인 화면
/// 와이어프레임 단계: 더미 인증 (입력값 상관없이 성공)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _saveLogin = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    // 와이어프레임 단계: 더미 인증 (입력값 상관없이 홈으로 이동)
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),

                // 앱 로고
                Center(
                  child: Text(
                    '단감',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // 서브타이틀
                Center(
                  child: Text(
                    '단순하게 요청하고 감동 받아가세요',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                    ),
                  ),
                ),
                const SizedBox(height: 60),

                // 이메일 입력
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: '이메일',
                    hintText: 'email@example.com',
                    labelStyle: TextStyle(color: AppTheme.grey700),
                    hintStyle: TextStyle(color: AppTheme.grey500),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey900, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),

                // 비밀번호 입력
                TextField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: '비밀번호',
                    hintText: '비밀번호를 입력하세요',
                    labelStyle: TextStyle(color: AppTheme.grey700),
                    hintStyle: TextStyle(color: AppTheme.grey500),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppTheme.grey900, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 16),

                // 로그인 저장 & 비밀번호 재설정
                Row(
                  children: [
                    Checkbox(
                      value: _saveLogin,
                      onChanged: (value) {
                        setState(() {
                          _saveLogin = value ?? false;
                        });
                      },
                      activeColor: AppTheme.grey900,
                    ),
                    Text(
                      '로그인 저장',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey700,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('비밀번호 재설정 (추후 구현)'),
                            backgroundColor: AppTheme.grey900,
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppTheme.grey700,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: const Text(
                        '비밀번호 재설정',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // 로그인 버튼
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.grey900,
                      foregroundColor: AppTheme.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      '로그인',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // 회원가입 버튼
                Center(
                  child: TextButton(
                    onPressed: () {
                      context.push('/signup');
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.grey700,
                    ),
                    child: const Text(
                      '회원가입',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // 구분선
                Row(
                  children: [
                    Expanded(child: Divider(color: AppTheme.grey400)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        '간편 로그인 (추후 구현)',
                        style: TextStyle(
                          color: AppTheme.grey600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppTheme.grey400)),
                  ],
                ),
                const SizedBox(height: 32),

                // SNS 로그인 아이콘 플레이스홀더
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialLoginPlaceholder(
                      icon: Icons.apple,
                      label: 'Apple',
                      onTap: _handleLogin,
                    ),
                    const SizedBox(width: 24),
                    _SocialLoginPlaceholder(
                      icon: Icons.email,
                      label: 'Google',
                      onTap: _handleLogin,
                    ),
                    const SizedBox(width: 24),
                    _SocialLoginPlaceholder(
                      icon: Icons.chat_bubble,
                      label: 'Kakao',
                      onTap: _handleLogin,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 소셜 로그인 플레이스홀더 (와이어프레임용)
class _SocialLoginPlaceholder extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialLoginPlaceholder({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.grey300, width: 1),
        ),
        child: Icon(
          icon,
          size: 24,
          color: AppTheme.grey700,
        ),
      ),
    );
  }
}
