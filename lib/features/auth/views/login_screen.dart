import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:danngam_app/features/auth/views/profile_setup_screen.dart';
import 'package:danngam_app/features/auth/views/signup_screen.dart';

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
    // 더미로 바로 프로필 설정 화면으로 이동
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),

                // 앱 로고
                const Center(
                  child: Text(
                    '단감',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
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
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 60),

                // 이메일 입력
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: '이메일',
                    hintText: 'email@example.com',
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),

                // 비밀번호 입력
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: '비밀번호',
                    hintText: '비밀번호를 입력하세요',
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
                    ),
                    const Text('로그인 저장'),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('비밀번호 재설정')),
                        );
                      },
                      style: TextButton.styleFrom(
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
                ElevatedButton(
                  onPressed: _handleLogin,
                  child: const Text('로그인'),
                ),
                const SizedBox(height: 16),

                // 회원가입 버튼
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },
                    child: const Text('회원가입'),
                  ),
                ),
                const SizedBox(height: 32),

                // 구분선
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey[400])),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        '간편 로그인',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey[400])),
                  ],
                ),
                const SizedBox(height: 32),

                // SNS 로그인 버튼들
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialLoginButton(
                      assetPath: 'assets/images/icon_apple.svg',
                      onTap: _handleLogin,
                    ),
                    const SizedBox(width: 24),
                    _SocialLoginButton(
                      assetPath: 'assets/images/icon_google.svg',
                      onTap: _handleLogin,
                    ),
                    const SizedBox(width: 24),
                    _SocialLoginButton(
                      assetPath: 'assets/images/icon_kakao.svg',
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

class _SocialLoginButton extends StatelessWidget {
  final String assetPath;
  final VoidCallback onTap;

  const _SocialLoginButton({
    required this.assetPath,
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
          border: Border.all(color: Colors.grey[300]!, width: 1),
        ),
        padding: const EdgeInsets.all(12),
        child: SvgPicture.asset(
          assetPath,
          colorFilter: ColorFilter.mode(
            Colors.grey[800]!,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
