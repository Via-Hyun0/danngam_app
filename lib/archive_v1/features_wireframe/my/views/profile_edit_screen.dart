import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/constants/random_nick.dart';
import 'package:danngam_app/features/auth/views/dialogs/region_picker_dialog.dart';

/// 프로필 수정 화면
/// Wireframe 단계: 닉네임, 지역, 프로필 아이콘 수정
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late TextEditingController _nicknameController;
  String? _selectedRegion;
  IconData _selectedIcon = Icons.person;

  // 선택 가능한 프로필 아이콘 목록
  final List<IconData> _availableIcons = [
    Icons.person,
    Icons.account_circle,
    Icons.face,
    Icons.mood,
    Icons.emoji_emotions,
    Icons.sentiment_satisfied,
    Icons.star,
    Icons.favorite,
  ];

  @override
  void initState() {
    super.initState();
    // TODO: 실제로는 현재 사용자 정보를 불러와야 함
    _nicknameController = TextEditingController(text: '김농부');
    _selectedRegion = '전북특별자치도 전주시';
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

  void _selectIcon() async {
    final result = await showModalBottomSheet<IconData>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildIconSelector(),
    );

    if (result != null) {
      setState(() {
        _selectedIcon = result;
      });
    }
  }

  void _saveProfile() {
    // Wireframe 단계: 로컬 state만 업데이트
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('프로필이 저장되었습니다'),
        backgroundColor: AppTheme.grey900,
        duration: const Duration(seconds: 2),
      ),
    );

    // 이전 화면으로 돌아가기
    context.pop();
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
          '프로필 수정',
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              // 프로필 아이콘
              GestureDetector(
                onTap: _selectIcon,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: AppTheme.grey300,
                      child: Icon(
                        _selectedIcon,
                        size: 60,
                        color: AppTheme.grey700,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.grey900,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 16,
                          color: AppTheme.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '아이콘 변경',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.grey600,
                ),
              ),
              const SizedBox(height: 32),

              // 닉네임 섹션
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '닉네임',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nicknameController,
                      maxLength: 15,
                      decoration: InputDecoration(
                        hintText: '닉네임을 입력하세요',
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
                          borderSide:
                              BorderSide(color: AppTheme.grey900, width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        counterStyle: TextStyle(color: AppTheme.grey600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: _regenerateNickname,
                    icon: Icon(Icons.refresh, color: AppTheme.grey700),
                    tooltip: '랜덤 생성',
                    style: IconButton.styleFrom(
                      backgroundColor: AppTheme.grey200,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 활동 지역 섹션
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '활동 지역',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _selectRegion,
                icon: Icon(
                  Icons.location_on_outlined,
                  color: _selectedRegion != null
                      ? AppTheme.grey900
                      : AppTheme.grey600,
                ),
                label: Text(
                  _selectedRegion ?? '지역을 선택하세요',
                  style: TextStyle(
                    color: _selectedRegion != null
                        ? AppTheme.grey900
                        : AppTheme.grey600,
                    fontWeight: _selectedRegion != null
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  alignment: Alignment.centerLeft,
                  side: BorderSide(
                    color: _selectedRegion != null
                        ? AppTheme.grey900
                        : AppTheme.grey300,
                    width: _selectedRegion != null ? 2 : 1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 48),

              // 저장 버튼
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grey900,
                    foregroundColor: AppTheme.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '저장',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 아이콘 선택 바텀시트
  Widget _buildIconSelector() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 핸들 바
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.grey400,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          // 제목
          Text(
            '프로필 아이콘 선택',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 24),

          // 아이콘 그리드
          GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemCount: _availableIcons.length,
            itemBuilder: (context, index) {
              final icon = _availableIcons[index];
              final isSelected = icon == _selectedIcon;

              return GestureDetector(
                onTap: () => Navigator.pop(context, icon),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 32,
                    color: isSelected ? AppTheme.white : AppTheme.grey700,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
