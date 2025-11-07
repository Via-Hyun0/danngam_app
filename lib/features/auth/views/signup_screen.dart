import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 회원가입 화면
/// 와이어프레임 단계: 기본 유효성 검증 + 약관 동의
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmController = TextEditingController();

  bool _agreeAll = false;
  bool _agreeTerms = false;
  bool _agreePrivacy = false;
  bool _agreeMarketing = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  bool get _canSignup {
    return _agreeTerms && _agreePrivacy;
  }

  void _toggleAgreeAll(bool? value) {
    setState(() {
      _agreeAll = value ?? false;
      _agreeTerms = _agreeAll;
      _agreePrivacy = _agreeAll;
      _agreeMarketing = _agreeAll;
    });
  }

  void _updateAgreeAll() {
    setState(() {
      _agreeAll = _agreeTerms && _agreePrivacy && _agreeMarketing;
    });
  }

  void _handleSignup() {
    // 유효성 검증
    if (_emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('이메일을 입력해주세요'),
          backgroundColor: AppTheme.grey900,
        ),
      );
      return;
    }

    if (_passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('비밀번호를 입력해주세요'),
          backgroundColor: AppTheme.grey900,
        ),
      );
      return;
    }

    if (_passwordController.text != _passwordConfirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('비밀번호가 일치하지 않습니다'),
          backgroundColor: AppTheme.grey900,
        ),
      );
      return;
    }

    if (!_canSignup) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('필수 약관에 동의해주세요'),
          backgroundColor: AppTheme.grey900,
        ),
      );
      return;
    }

    // 회원가입 성공 -> 프로필 설정으로 이동
    context.go('/profile-setup');
  }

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
          '회원가입',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),

              // 이메일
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

              // 비밀번호
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: '비밀번호',
                  hintText: '8자 이상 입력',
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

              // 비밀번호 확인
              TextField(
                controller: _passwordConfirmController,
                decoration: InputDecoration(
                  labelText: '비밀번호 확인',
                  hintText: '비밀번호를 다시 입력',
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
              const SizedBox(height: 32),

              Divider(color: AppTheme.grey300),
              const SizedBox(height: 16),

              // 전체 동의
              CheckboxListTile(
                value: _agreeAll,
                onChanged: _toggleAgreeAll,
                title: Text(
                  '전체 동의',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppTheme.grey900,
              ),
              Divider(color: AppTheme.grey300),
              const SizedBox(height: 8),

              // 이용약관 동의
              CheckboxListTile(
                value: _agreeTerms,
                onChanged: (value) {
                  setState(() {
                    _agreeTerms = value ?? false;
                    _updateAgreeAll();
                  });
                },
                title: Row(
                  children: [
                    Text(
                      '이용약관 동의',
                      style: TextStyle(color: AppTheme.grey900),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(필수)',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey700,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.chevron_right, size: 20),
                      color: AppTheme.grey600,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('약관 페이지 (추후 구현)'),
                            backgroundColor: AppTheme.grey900,
                          ),
                        );
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppTheme.grey900,
              ),

              // 개인정보 처리방침 동의
              CheckboxListTile(
                value: _agreePrivacy,
                onChanged: (value) {
                  setState(() {
                    _agreePrivacy = value ?? false;
                    _updateAgreeAll();
                  });
                },
                title: Row(
                  children: [
                    Text(
                      '개인정보 처리방침',
                      style: TextStyle(color: AppTheme.grey900),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(필수)',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey700,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.chevron_right, size: 20),
                      color: AppTheme.grey600,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('개인정보 처리방침 (추후 구현)'),
                            backgroundColor: AppTheme.grey900,
                          ),
                        );
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppTheme.grey900,
              ),

              // 마케팅 정보 수신 동의
              CheckboxListTile(
                value: _agreeMarketing,
                onChanged: (value) {
                  setState(() {
                    _agreeMarketing = value ?? false;
                    _updateAgreeAll();
                  });
                },
                title: Row(
                  children: [
                    Text(
                      '마케팅 정보 수신',
                      style: TextStyle(color: AppTheme.grey900),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(선택)',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey600,
                      ),
                    ),
                  ],
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppTheme.grey900,
              ),

              const SizedBox(height: 32),

              // 회원가입 버튼
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _canSignup ? _handleSignup : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _canSignup ? AppTheme.grey900 : AppTheme.grey400,
                    foregroundColor: AppTheme.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    disabledBackgroundColor: AppTheme.grey400,
                    disabledForegroundColor: AppTheme.white,
                  ),
                  child: const Text(
                    '회원가입',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
