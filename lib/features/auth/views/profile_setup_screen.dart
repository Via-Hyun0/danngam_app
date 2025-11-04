import 'package:flutter/material.dart';
import 'package:danngam_app/core/constants/random_nick.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';
import 'package:danngam_app/features/auth/views/dialogs/region_picker_dialog.dart';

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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('지역이 선택되었습니다')),
        );
      }
    }
  }

  void _complete() {
    if (_selectedRegion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('활동 지역을 선택해주세요')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const RootTab()),
    );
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
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nicknameController,
                      maxLength: 15,
                      decoration: const InputDecoration(
                        hintText: '닉네임',
                        labelText: '닉네임',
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

              // 완료 버튼
              ElevatedButton(
                onPressed: _complete,
                child: const Text('시작하기'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
