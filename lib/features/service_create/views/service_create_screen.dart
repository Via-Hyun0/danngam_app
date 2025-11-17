import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/service.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/features/service_create/views/dialogs/location_picker_dialog.dart';
import 'package:danngam_app/features/service_create/components/equipment_selection_widget.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';

/// ServiceCreateScreen (서비스 등록 화면)
/// 사업자가 새로운 서비스를 등록하는 다단계 폼
class ServiceCreateScreen extends ConsumerStatefulWidget {
  const ServiceCreateScreen({super.key});

  @override
  ConsumerState<ServiceCreateScreen> createState() =>
      _ServiceCreateScreenState();
}

class _ServiceCreateScreenState extends ConsumerState<ServiceCreateScreen> {
  int _currentStep = 0;

  // Form data
  ServiceType? _selectedType;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedLocation;
  final _priceController = TextEditingController();
  String _priceUnit = '';
  List<Equipment> _selectedEquipment = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.grey900),
          onPressed: () => _handleClose(context),
        ),
        title: Text(
          '서비스 등록',
          style: const TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppTheme.grey300,
            height: 1,
          ),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          _buildProgressIndicator(),

          // Step content
          Expanded(
            child: _buildStepContent(),
          ),

          // Bottom buttons
          _buildBottomButtons(),
        ],
      ),
    );
  }

  /// Progress indicator
  Widget _buildProgressIndicator() {
    final totalSteps = _selectedType == ServiceType.ground ? 6 : 5;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            'Step ${_currentStep + 1}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: (_currentStep + 1) / totalSteps,
              backgroundColor: AppTheme.grey200,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.grey900),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$totalSteps',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  /// Step content
  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1ServiceType();
      case 1:
        return _buildStep2BasicInfo();
      case 2:
        return _buildStep3Location();
      case 3:
        return _buildStep4Price();
      case 4:
        if (_selectedType == ServiceType.ground) {
          return _buildStep5Equipment();
        } else {
          return _buildStep6Review();
        }
      case 5:
        return _buildStep6Review();
      default:
        return const SizedBox();
    }
  }

  /// Step 1: 서비스 타입 선택
  Widget _buildStep1ServiceType() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '어떤 서비스를 제공하시나요?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '제공하실 서비스 유형을 선택해주세요',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 32),
          _buildServiceTypeCard(
            type: ServiceType.dry,
            icon: Icons.wb_sunny_outlined,
            title: '건조 서비스',
            description: '농산물 건조 대행 (컨테이너 단위, IoT 모니터링)',
            isSelected: _selectedType == ServiceType.dry,
            onTap: () {
              setState(() {
                _selectedType = ServiceType.dry;
                _priceUnit = '컨테이너당';
              });
            },
          ),
          const SizedBox(height: 16),
          _buildServiceTypeCard(
            type: ServiceType.ground,
            icon: Icons.agriculture_outlined,
            title: '지상 작업',
            description: '농기계 작업 대행 (트랙터, 콤바인 등)',
            isSelected: _selectedType == ServiceType.ground,
            onTap: () {
              setState(() {
                _selectedType = ServiceType.ground;
                _priceUnit = '평당';
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildServiceTypeCard({
    required ServiceType type,
    required IconData icon,
    required String title,
    required String description,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.grey100 : AppTheme.white,
          border: Border.all(
            color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.grey900 : AppTheme.grey200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 32,
                color: isSelected ? AppTheme.white : AppTheme.grey600,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? AppTheme.grey900 : AppTheme.grey800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppTheme.grey900,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  /// Step 2: 기본 정보
  Widget _buildStep2BasicInfo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '서비스 정보를 입력해주세요',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            '서비스 제목',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: '예: 고추 건조 서비스',
              hintStyle: TextStyle(color: AppTheme.grey400),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppTheme.grey300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '서비스 설명',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _descriptionController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: '서비스에 대해 자세히 설명해주세요',
              hintStyle: TextStyle(color: AppTheme.grey400),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppTheme.grey300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Step 3: 위치
  Widget _buildStep3Location() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '서비스 제공 지역을 선택해주세요',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () async {
              final result = await showDialog<String>(
                context: context,
                builder: (context) => LocationPickerDialog(
                  initialProvince: _selectedLocation?.split(' ').first,
                  initialCity: _selectedLocation?.split(' ').last,
                ),
              );

              if (result != null) {
                setState(() {
                  _selectedLocation = result;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: AppTheme.grey600,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedLocation ?? '지역을 선택해주세요',
                      style: TextStyle(
                        fontSize: 15,
                        color: _selectedLocation != null
                            ? AppTheme.grey900
                            : AppTheme.grey400,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppTheme.grey600,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Step 4: 가격
  Widget _buildStep4Price() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '서비스 가격을 설정해주세요',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            '가격 (만원)',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _priceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: '예: 15',
              suffixText: '만원 $_priceUnit',
              hintStyle: TextStyle(color: AppTheme.grey400),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppTheme.grey300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 20,
                  color: AppTheme.grey700,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '가격은 $_priceUnit 기준입니다',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Step 5: 장비 선택 (지상 작업만)
  Widget _buildStep5Equipment() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '보유 장비를 선택해주세요',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '작업에 사용할 장비를 선택해주세요',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 32),
          EquipmentSelectionWidget(
            initialSelected: _selectedEquipment,
            onSelectionChanged: (selected) {
              setState(() {
                _selectedEquipment = selected;
              });
            },
          ),
        ],
      ),
    );
  }

  /// Step 6: 확인 및 등록
  Widget _buildStep6Review() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '서비스 정보를 확인해주세요',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 32),
          _buildReviewItem('서비스 유형', _selectedType?.displayName ?? ''),
          _buildReviewItem('제목', _titleController.text),
          _buildReviewItem('설명', _descriptionController.text),
          _buildReviewItem('지역', _selectedLocation ?? ''),
          _buildReviewItem(
            '가격',
            '${_priceController.text}만원 $_priceUnit',
          ),
          if (_selectedType == ServiceType.ground)
            _buildReviewItem(
              '사용 장비',
              _selectedEquipment.isEmpty
                  ? '-'
                  : _selectedEquipment.map((e) => e.name).join(', '),
            ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value.isEmpty ? '-' : value,
            style: const TextStyle(
              fontSize: 15,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }

  /// Bottom buttons
  Widget _buildBottomButtons() {
    final isLastStep = (_selectedType == ServiceType.ground && _currentStep == 5) ||
        (_selectedType != ServiceType.ground && _currentStep == 4);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300),
        ),
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _currentStep--;
                  });
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: AppTheme.grey400),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '이전',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _canProceed() ? () => _handleNext() : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
                disabledBackgroundColor: AppTheme.grey300,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                isLastStep ? '등록하기' : '다음',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    switch (_currentStep) {
      case 0:
        return _selectedType != null;
      case 1:
        return _titleController.text.isNotEmpty &&
            _descriptionController.text.isNotEmpty;
      case 2:
        return _selectedLocation != null;
      case 3:
        return _priceController.text.isNotEmpty;
      case 4:
      case 5:
        return true;
      default:
        return false;
    }
  }

  void _handleNext() {
    final totalSteps = _selectedType == ServiceType.ground ? 6 : 5;

    if (_currentStep < totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
    } else {
      // 등록 완료
      _handleSubmit();
    }
  }

  void _handleSubmit() {
    // 폼 검증
    if (_selectedType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('서비스 유형을 선택해주세요')),
      );
      return;
    }

    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('제목을 입력해주세요')),
      );
      return;
    }

    if (_descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('설명을 입력해주세요')),
      );
      return;
    }

    if (_selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('지역을 선택해주세요')),
      );
      return;
    }

    if (_priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('가격을 입력해주세요')),
      );
      return;
    }

    // Ground 서비스인 경우 장비 선택 확인
    if (_selectedType == ServiceType.ground && _selectedEquipment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('사용할 장비를 선택해주세요')),
      );
      return;
    }

    // 현재 사용자 정보 가져오기
    final currentUser = ref.read(currentUserProvider);

    // 새 서비스 생성
    final newService = Service(
      id: 'service_${DateTime.now().millisecondsSinceEpoch}',
      providerId: currentUser.id,
      providerName: currentUser.name,
      type: _selectedType!,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      location: _selectedLocation!,
      distance: 0.0, // 거리는 나중에 계산
      rating: 0.0, // 초기 평점
      completedCount: 0, // 초기 완료 건수
      price: int.tryParse(_priceController.text) ?? 0,
      priceUnit: _priceUnit,
      equipment: _selectedEquipment,
      reviewSnippets: const [],
      createdAt: DateTime.now(),
      isAvailable: true,
    );

    // 서비스 추가
    ref.read(servicesProvider.notifier).addService(newService);

    // 성공 메시지 및 네비게이션
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('서비스가 등록되었습니다'),
        backgroundColor: AppTheme.grey900,
      ),
    );

    // 생성된 서비스 상세 페이지로 이동
    context.go('/service/${newService.id}');
  }

  void _handleClose(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.white,
        title: const Text(
          '등록을 취소하시겠습니까?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),
        content: Text(
          '지금까지 입력한 내용이 모두 사라집니다',
          style: TextStyle(
            fontSize: 14,
            color: AppTheme.grey600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              '계속 작성',
              style: TextStyle(
                color: AppTheme.grey600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.pop();
            },
            child: const Text(
              '취소',
              style: TextStyle(
                color: AppTheme.grey900,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}