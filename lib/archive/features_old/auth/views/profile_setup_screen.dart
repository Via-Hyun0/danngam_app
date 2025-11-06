import 'package:danngam_app/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:danngam_app/core/constants/random_nick.dart';
import 'package:danngam_app/features/auth/views/dialogs/region_picker_dialog.dart';
import 'package:go_router/go_router.dart';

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
    _nicknameController.text = generateRandomNickname();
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
      const SnackBar(
        content: Text('활동 지역을 선택해주세요'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _startAsUser() {
    if (_selectedRegion == null) {
      _showRegionRequiredSnackBar();
      return;
    }

    context.go('/home');
  }

  void _startAsPartner() {
    if (_selectedRegion == null) {
      _showRegionRequiredSnackBar();
      return;
    }

    context.push('/equipment-registration');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필 설정'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),

              // 프로필 이미지
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[300],
                  child: Icon(
                    Icons.account_circle,
                    size: 120,
                    color: Colors.grey[600],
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
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nicknameController,
                      maxLength: 15,
                      decoration: const InputDecoration(
                        hintText: '닉네임',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: _regenerateNickname,
                    icon: const Icon(Icons.refresh),
                    tooltip: '다시 생성',
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 활동 지역 섹션
              Text(
                '활동 지역',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _selectRegion,
                icon: const Icon(Icons.location_on_outlined),
                label: Text(_selectedRegion ?? '지역 선택하기'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  alignment: Alignment.centerLeft,
                ),
              ),

              const Spacer(),

              // 버튼들
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _startAsUser,
                      child: const Text('시작하기'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _startAsPartner,
                      child: const Text('농기계 등록하기'),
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
