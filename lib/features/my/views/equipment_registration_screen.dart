import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/equipment.dart';

/// Equipment Registration Screen
/// 파트너가 프로필 설정 후 장비를 등록하는 화면
/// Grayscale 테마 사용, Material Icons만 사용 (이모지 금지)
class EquipmentRegistrationScreen extends StatefulWidget {
  const EquipmentRegistrationScreen({super.key});

  @override
  State<EquipmentRegistrationScreen> createState() =>
      _EquipmentRegistrationScreenState();
}

class _EquipmentRegistrationScreenState
    extends State<EquipmentRegistrationScreen> {
  // Form Controllers
  final _manufacturerController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();

  // Dropdown Values
  String? _selectedEquipmentType;
  String? _selectedStatus;

  // Equipment Type Options
  final List<String> _equipmentTypes = [
    '트랙터',
    '콤바인',
    '드론',
    '경운기',
    '이앙기',
    '관리기',
    '로터베이터',
    '분무기',
    '파종기',
    '수확기',
    '기타',
  ];

  // Status Options
  final List<String> _statusOptions = [
    '점검완료',
    '정상',
    '수리필요',
    '점검필요',
  ];

  @override
  void dispose() {
    _manufacturerController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  bool _canRegister() {
    return _selectedEquipmentType != null;
  }

  void _handleRegister() {
    if (!_canRegister()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('장비 종류를 선택해주세요'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // 새 장비 생성
    final newEquipment = Equipment(
      name: _selectedEquipmentType!,
      manufacturer: _manufacturerController.text.trim().isEmpty
          ? '-'
          : _manufacturerController.text.trim(),
      model: _modelController.text.trim().isEmpty
          ? '-'
          : _modelController.text.trim(),
      year: _yearController.text.trim().isEmpty
          ? 0
          : int.tryParse(_yearController.text.trim()) ?? 0,
      status: _selectedStatus ?? '정상',
      lastWork: '-',
      isPrimary: DummyData.dummyUserEquipment.isEmpty,
    );

    // 더미 데이터에 추가
    DummyData.dummyUserEquipment.add(newEquipment);

    // 성공 메시지
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('장비가 등록되었습니다'),
        duration: Duration(seconds: 2),
      ),
    );

    // 홈으로 이동
    context.go('/home');
  }

  void _handleSkip() {
    // 바로 홈으로 이동
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('장비 등록'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '보유 장비 등록',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '작업에 사용할 장비를 등록해주세요',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey600,
              ),
            ),
            const SizedBox(height: 32),

            // 장비 종류 (필수)
            _buildSectionTitle('장비 종류', required: true),
            const SizedBox(height: 8),
            _buildEquipmentTypeDropdown(),
            const SizedBox(height: 24),

            // 제조사 (선택)
            _buildSectionTitle('제조사'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _manufacturerController,
              hintText: '예: 존디어, LS엠트론, 쿠보타 등',
            ),
            const SizedBox(height: 24),

            // 모델명 (선택)
            _buildSectionTitle('모델명'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _modelController,
              hintText: '예: 6M Series, XR7 등',
            ),
            const SizedBox(height: 24),

            // 연식 (선택)
            _buildSectionTitle('연식'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _yearController,
              hintText: '예: 2020',
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
              ],
            ),
            const SizedBox(height: 24),

            // 현재 상태 (선택)
            _buildSectionTitle('현재 상태'),
            const SizedBox(height: 8),
            _buildStatusDropdown(),
            const SizedBox(height: 40),

            // 등록하기 버튼
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canRegister() ? _handleRegister : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _canRegister() ? AppTheme.grey900 : AppTheme.grey300,
                  foregroundColor: AppTheme.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '등록하기',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 나중에 버튼
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: _handleSkip,
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.grey600,
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: const Text(
                  '나중에',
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
    );
  }

  Widget _buildSectionTitle(String title, {bool required = false}) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey800,
          ),
        ),
        if (required) ...[
          const SizedBox(width: 4),
          const Text(
            '*',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildEquipmentTypeDropdown() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: _selectedEquipmentType != null
              ? AppTheme.grey900
              : AppTheme.grey300,
          width: _selectedEquipmentType != null ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
        color: AppTheme.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _selectedEquipmentType,
          hint: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '장비 종류 선택',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey500,
              ),
            ),
          ),
          icon: const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.arrow_drop_down, color: AppTheme.grey600),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          items: _equipmentTypes.map((String type) {
            return DropdownMenuItem<String>(
              value: type,
              child: Text(
                type,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey900,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedEquipmentType = newValue;
            });
          },
        ),
      ),
    );
  }

  Widget _buildStatusDropdown() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.grey300),
        borderRadius: BorderRadius.circular(8),
        color: AppTheme.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _selectedStatus,
          hint: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '상태 선택',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey500,
              ),
            ),
          ),
          icon: const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.arrow_drop_down, color: AppTheme.grey600),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          items: _statusOptions.map((String status) {
            return DropdownMenuItem<String>(
              value: status,
              child: Text(
                status,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey900,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedStatus = newValue;
            });
          },
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 14,
          color: AppTheme.grey500,
        ),
        filled: true,
        fillColor: AppTheme.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppTheme.grey300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppTheme.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      style: const TextStyle(
        fontSize: 14,
        color: AppTheme.grey900,
      ),
    );
  }
}
