import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/constants/random_nick.dart';
import 'package:danngam_app/features/auth/views/dialogs/region_picker_dialog.dart';

/// 프로필 설정 화면
/// 닉네임 자동 생성 + 지역 선택 + 역할 선택 (농가/파트너)
class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  late TextEditingController _nicknameController;
  String? _selectedRegion;

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController(text: generateRandomNickname());
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  void _regenerateNickname() {
    setState(() {
      _nicknameController.text = generateRandomNickname();
    });
  }

  void _selectRegion() async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => const RegionPickerDialog(),
    );

    if (result != null) {
      setState(() {
        _selectedRegion = result;
      });
    }
  }

  void _showRegionRequiredSnackBar() {
    // 기존 스낵바 제거 후 새로 표시 (중복 방지)
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('활동 지역을 선택해주세요'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _startAsUser() {
    if (_selectedRegion == null) {
      _showRegionRequiredSnackBar();
      return;
    }

    // 농가로 시작 -> 홈으로 이동
    context.go('/home');
  }

  void _startAsPartner() {
    if (_selectedRegion == null) {
      _showRegionRequiredSnackBar();
      return;
    }

    // 파트너로 시작 -> 홈으로 이동 (와이어프레임 단계)
    // TODO: 향후 장비 등록 화면 완성 시 context.push('/equipment-registration')로 변경
    context.go('/home');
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
          '프로필 설정',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),

              // 프로필 이미지
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: AppTheme.grey300,
                  child: Icon(
                    Icons.account_circle,
                    size: 120,
                    color: AppTheme.grey600,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // 닉네임 섹션
              Text(
                '닉네임',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey800,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nicknameController,
                      maxLength: 15,
                      decoration: InputDecoration(
                        hintText: '닉네임',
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
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    child: IconButton(
                      onPressed: _regenerateNickname,
                      icon: Icon(Icons.refresh, color: AppTheme.grey700),
                      tooltip: '다시 생성',
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.grey200,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 활동 지역 섹션
              Text(
                '활동 지역 (필수)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey800,
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _selectRegion,
                icon: Icon(
                  Icons.location_on_outlined,
                  color: _selectedRegion != null ? AppTheme.grey900 : AppTheme.grey600,
                ),
                label: Text(
                  _selectedRegion ?? '지역 선택하기',
                  style: TextStyle(
                    color: _selectedRegion != null ? AppTheme.grey900 : AppTheme.grey600,
                    fontWeight: _selectedRegion != null ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  alignment: Alignment.centerLeft,
                  side: BorderSide(
                    color: _selectedRegion != null ? AppTheme.grey900 : AppTheme.grey300,
                    width: _selectedRegion != null ? 2 : 1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              const Spacer(),

              // 안내 문구
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 20, color: AppTheme.grey700),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '역할은 나중에 변경할 수 있습니다',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 역할 선택 버튼
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _startAsUser,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.grey900,
                        side: BorderSide(color: AppTheme.grey300, width: 1),
                        minimumSize: const Size(0, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person_outline, size: 24),
                          const SizedBox(height: 4),
                          const Text(
                            '농가로 시작',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _startAsPartner,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.grey900,
                        foregroundColor: AppTheme.white,
                        elevation: 0,
                        minimumSize: const Size(0, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.build_outlined, size: 24),
                          const SizedBox(height: 4),
                          const Text(
                            '파트너로 시작',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
