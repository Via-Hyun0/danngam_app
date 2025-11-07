import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/views/location_selection_bottom_sheet.dart';
import 'package:danngam_app/features/job_create/views/dialogs/request_equipment_dialog.dart';

class JobCreateScreen extends StatefulWidget {
  const JobCreateScreen({super.key});

  @override
  State<JobCreateScreen> createState() => _JobCreateScreenState();
}

class _JobCreateScreenState extends State<JobCreateScreen> {
  int _currentStep = 0;
  final int _totalSteps = 7;

  // Step 1: 작업 종류
  String _title = '';
  String? _selectedCategory;

  // Step 2: 위치 선택
  String _address = '';

  // Step 3: 장비 선택
  String _equipmentTab = '경운·정지';
  final List<String> _selectedEquipment = [];
  bool _noEquipmentNeeded = false; // "장비 없음" 선택 여부

  // Step 4: 일정 선택
  DateTime? _startDate;
  DateTime? _endDate;
  bool _flexibleSchedule = false; // 유연한 일정

  // Step 5: 규모 및 단가
  String _priceType = '면적 단가'; // 기본값을 면적 단가로 변경 (농장 특화)
  String _hours = '';
  String _count = '';
  String _price = '';
  String _area = ''; // 면적 (ha)

  // Controllers for real-time calculation
  final TextEditingController _hoursController = TextEditingController();
  final TextEditingController _countController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _areaController = TextEditingController(); // 면적 입력

  // Calculated total amount
  double _totalAmount = 0;

  // Step 6: 추가 정보
  String _description = '';
  final List<String> _selectedTools = []; // 보조 도구 (버튼 그리드)
  bool _preferLocalPartner = false; // 인근 지역 우선
  bool _preferExperienced = false; // 경험 많은 작업자 선호
  bool _provideMeals = false; // 식사 제공
  bool _provideAccommodation = false; // 숙소 제공
  final List<String?> _photos = [null, null, null]; // 사진 첨부 (최대 3장)

  final List<String> _categories = [
    '경운·정지',
    '파종·이식',
    '방제·시비',
    '재배·관리',
    '수확·운반',
    '기타 지원',
  ];

  // 카테고리 아이콘 및 설명
  final Map<String, IconData> _categoryIcons = {
    '경운·정지': Icons.agriculture,
    '파종·이식': Icons.energy_savings_leaf,
    '방제·시비': Icons.pest_control,
    '재배·관리': Icons.settings,
    '수확·운반': Icons.inventory_2,
    '기타 지원': Icons.more_horiz,
  };

  final Map<String, String> _categoryDescriptions = {
    '경운·정지': '로터베이터, 도저 작업 등',
    '파종·이식': '씨앗 뿌리기, 모종 심기',
    '방제·시비': '농약·비료 살포 작업',
    '재배·관리': '잡초 제거, 가지치기 등',
    '수확·운반': '수확 및 운반 작업',
    '기타 지원': '건조, 선별, 포장 등',
  };

  final Map<String, List<String>> _equipmentByCategory = {
    '경운·정지': ['트랙터 (70마력)', '트랙터 (100마력)', '로터베이터', '쟁기'],
    '파종·이식': ['이앙기', '파종기', '트랜스플랜터', '감자심기'],
    '방제·시비': ['방제기 (SS기)', '드론 방제', '비료살포기', '분무기'],
    '재배·관리': ['예초기', '멀칭기', '제초기', '전정가위'],
    '수확·운반': ['콤바인', '수확기', '운반차', '지게차'],
    '기타 지원': ['건조기', '탈곡기', '선별기', '포장기'],
  };

  // 장비 설명
  final Map<String, String> _equipmentDescriptions = {
    '트랙터 (70마력)': '중형 트랙터, 경운·정지 작업에 적합',
    '트랙터 (100마력)': '대형 트랙터, 넓은 면적 작업 가능',
    '로터베이터': '경운기, 밭갈이 및 흙을 부드럽게 만드는 작업',
    '쟁기': '논·밭 갈이 전용 장비',
    '이앙기': '모내기 작업 전용, 벼 이앙에 사용',
    '파종기': '씨앗 뿌리기 작업, 다양한 작물 가능',
    '트랜스플랜터': '모종 심기 작업, 채소류에 적합',
    '감자심기': '감자 파종 전용 장비',
    '방제기 (SS기)': '농약 살포 장비, 과수원·밭 방제',
    '드론 방제': '무인 드론 방제, 빠르고 효율적',
    '비료살포기': '비료 뿌리기 전용 장비',
    '분무기': '소규모 농약·비료 살포',
    '예초기': '풀 베기 작업, 논두렁·밭두렁 관리',
    '멀칭기': '비닐 멀칭 작업, 잡초 방지',
    '제초기': '잡초 제거 전용 장비',
    '전정가위': '과수 가지치기 작업',
    '콤바인': '벼·보리 수확 전용, 탈곡까지 한번에',
    '수확기': '다양한 작물 수확 가능',
    '운반차': '수확물 운반, 농기계 이동',
    '지게차': '중량물 운반, 적재 작업',
    '건조기': '수확물 건조 작업',
    '탈곡기': '곡물 탈곡 전용 장비',
    '선별기': '수확물 크기별 선별',
    '포장기': '농산물 포장 작업',
  };

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _goToStep(int step) {
    setState(() {
      _currentStep = step;
    });
  }

  void _completeRegistration() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('작업이 등록되었습니다'),
        duration: Duration(seconds: 2),
      ),
    );
    context.pop();
  }

  @override
  void dispose() {
    _hoursController.dispose();
    _countController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  void _calculateTotalAmount() {
    double total = 0;

    if (_priceType == '면적 단가') {
      final area = double.tryParse(_areaController.text) ?? 0;
      final price = double.tryParse(_priceController.text) ?? 0;
      total = area * price;
    } else if (_priceType == '시급') {
      final hours = double.tryParse(_hoursController.text) ?? 0;
      final price = double.tryParse(_priceController.text) ?? 0;
      total = hours * price;
    } else if (_priceType == '일급') {
      final count = double.tryParse(_countController.text) ?? 0;
      final price = double.tryParse(_priceController.text) ?? 0;
      total = count * price;
    }

    setState(() {
      _totalAmount = total;
    });
  }

  String _formatCurrency(double amount) {
    final formatter = NumberFormat('#,###');
    return '₩${formatter.format(amount.round())}';
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.grey900,
              onPrimary: AppTheme.white,
              surface: AppTheme.white,
              onSurface: AppTheme.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 등록'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          _buildProgressBar(),
          Expanded(
            child: _buildCurrentStep(),
          ),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final progress = (_currentStep + 1) / _totalSteps;
    return Column(
      children: [
        Container(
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
              const Spacer(),
              Text(
                '${(_currentStep + 1)}/$_totalSteps',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
        ),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppTheme.grey200,
          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.grey900),
          minHeight: 4,
        ),
      ],
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildStep1();
      case 1:
        return _buildStep2();
      case 2:
        return _buildStep3();
      case 3:
        return _buildStep4();
      case 4:
        return _buildStep5();
      case 5:
        return _buildStep6();
      case 6:
        return _buildStep7();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '작업 종류',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '제목',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: '예: 콤바인 벼 수확 작업 / 과수원 방제 작업',
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) => _title = value,
          ),
          const SizedBox(height: 32),
          const Text(
            '카테고리',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.8,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category;
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.grey900 : AppTheme.white,
                    border: Border.all(
                      color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _categoryIcons[category],
                        size: 32,
                        color: isSelected ? AppTheme.white : AppTheme.grey700,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppTheme.white : AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _categoryDescriptions[category] ?? '',
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected ? AppTheme.grey300 : AppTheme.grey600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '위치 선택',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '작업 주소',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () async {
              final selectedLocation = await showModalBottomSheet<String>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: LocationSelectionBottomSheet(
                    initialLocation: _address.isNotEmpty ? _address : null,
                  ),
                ),
              );

              if (selectedLocation != null && selectedLocation.isNotEmpty) {
                setState(() {
                  _address = selectedLocation;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
                color: AppTheme.white,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _address.isNotEmpty
                          ? _address
                          : '예: 경기도 이천시 모가면',
                      style: TextStyle(
                        fontSize: 14,
                        color: _address.isNotEmpty
                            ? AppTheme.grey900
                            : AppTheme.grey500,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: AppTheme.grey600),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // GPS 현재 위치 버튼
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('GPS 위치 가져오기 (추후 구현)'),
                    duration: Duration(seconds: 2),
                  ),
                );
                // TODO: GPS 권한 요청 및 현재 위치 가져오기
                // 예시: _address = "현재 위치 (경기도 이천시...)";
              },
              icon: const Icon(Icons.my_location, size: 18),
              label: const Text('현재 위치로 설정'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.grey900,
                side: const BorderSide(color: AppTheme.grey300),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // 지도 영역 (선택 가능)
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('지도에서 위치 선택 (추후 구현)'),
                  duration: Duration(seconds: 2),
                ),
              );
              // TODO: 지도 선택 화면으로 이동
            },
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.map, size: 48, color: AppTheme.grey400),
                  const SizedBox(height: 8),
                  const Text(
                    '지도 영역',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.grey900,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.location_searching, size: 16, color: AppTheme.white),
                        SizedBox(width: 6),
                        Text(
                          '지도에서 위치 선택',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '장비 선택',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _noEquipmentNeeded
                  ? '장비 불필요 작업으로 선택됨'
                  : '최대 2개까지 선택 가능 (${_selectedEquipment.length}/2)',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppTheme.grey300, width: 1),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((category) {
                final isSelected = _equipmentTab == category;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _equipmentTab = category;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isSelected ? AppTheme.grey900 : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected ? AppTheme.grey900 : AppTheme.grey600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: (_equipmentByCategory[_equipmentTab]?.length ?? 0) + 1, // +1 for "장비 없음"
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              // 첫 번째 항목: "장비 없음"
              if (index == 0) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _noEquipmentNeeded = !_noEquipmentNeeded;
                      if (_noEquipmentNeeded) {
                        // "장비 없음" 선택 시 다른 장비 선택 해제
                        _selectedEquipment.clear();
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _noEquipmentNeeded ? AppTheme.grey900 : AppTheme.white,
                      border: Border.all(
                        color: _noEquipmentNeeded ? AppTheme.grey900 : AppTheme.grey300,
                        width: _noEquipmentNeeded ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.block,
                          color: _noEquipmentNeeded ? AppTheme.white : AppTheme.grey600,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '장비 없음',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _noEquipmentNeeded ? AppTheme.white : AppTheme.grey900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '인력만 필요한 작업 (장비 불필요)',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _noEquipmentNeeded ? AppTheme.grey300 : AppTheme.grey600,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_noEquipmentNeeded)
                          const Icon(
                            Icons.check_circle,
                            color: AppTheme.white,
                            size: 24,
                          ),
                      ],
                    ),
                  ),
                );
              }

              // 나머지 항목: 일반 장비
              final equipment = _equipmentByCategory[_equipmentTab]![index - 1];
              final isSelected = _selectedEquipment.contains(equipment);
              final isDisabled = _noEquipmentNeeded; // "장비 없음" 선택 시 비활성화

              return InkWell(
                onTap: isDisabled ? null : () {
                  setState(() {
                    if (isSelected) {
                      _selectedEquipment.remove(equipment);
                    } else {
                      if (_selectedEquipment.length < 2) {
                        _selectedEquipment.add(equipment);
                        _noEquipmentNeeded = false; // 다른 장비 선택 시 "장비 없음" 해제
                      }
                    }
                  });
                },
                child: Opacity(
                  opacity: isDisabled ? 0.4 : 1.0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.grey900 : AppTheme.white,
                      border: Border.all(
                        color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                        width: isSelected ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.agriculture,
                          color: isSelected ? AppTheme.white : AppTheme.grey600,
                          size: 28,
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              equipment,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? AppTheme.white : AppTheme.grey900,
                              ),
                            ),
                            if (_equipmentDescriptions.containsKey(equipment)) ...[
                              const SizedBox(height: 4),
                              Text(
                                _equipmentDescriptions[equipment]!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isSelected ? AppTheme.grey300 : AppTheme.grey600,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: AppTheme.white,
                          size: 24,
                        ),
                    ],
                  ),
                ),
                ),
              );
            },
          ),
        ),
        // 장비 요청 버튼
        Padding(
          padding: const EdgeInsets.all(16),
          child: OutlinedButton.icon(
            onPressed: () async {
              await RequestEquipmentDialog.show(context);
              // TODO: 요청된 장비 정보 처리
            },
            icon: const Icon(Icons.add_circle_outline, size: 18),
            label: const Text('목록에 없는 장비 요청'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.grey900,
              side: const BorderSide(color: AppTheme.grey300),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        // 선택된 장비 요약 바 (하단 고정)
        if (_selectedEquipment.isNotEmpty || _noEquipmentNeeded)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: const BoxDecoration(
              color: AppTheme.grey900,
              border: Border(
                top: BorderSide(color: AppTheme.grey300, width: 1),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: AppTheme.white, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _noEquipmentNeeded
                        ? '선택된 장비: 장비 없음'
                        : '선택된 장비: ${_selectedEquipment.join(', ')} (${_selectedEquipment.length}/2)',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildStep4() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '일정 선택',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '작업 시작일',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _selectDate(context, true),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, color: AppTheme.grey600),
                  const SizedBox(width: 12),
                  Text(
                    _startDate != null
                        ? '${_startDate!.year}-${_startDate!.month.toString().padLeft(2, '0')}-${_startDate!.day.toString().padLeft(2, '0')}'
                        : '날짜 선택',
                    style: TextStyle(
                      fontSize: 14,
                      color: _startDate != null ? AppTheme.grey900 : AppTheme.grey500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '작업 종료일',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _selectDate(context, false),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, color: AppTheme.grey600),
                  const SizedBox(width: 12),
                  Text(
                    _endDate != null
                        ? '${_endDate!.year}-${_endDate!.month.toString().padLeft(2, '0')}-${_endDate!.day.toString().padLeft(2, '0')}'
                        : '날짜 선택',
                    style: TextStyle(
                      fontSize: 14,
                      color: _endDate != null ? AppTheme.grey900 : AppTheme.grey500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // 유연한 일정 체크박스
          CheckboxListTile(
            title: const Text(
              '날씨나 일정에 따라 조정 가능',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            value: _flexibleSchedule,
            onChanged: (value) {
              setState(() {
                _flexibleSchedule = value ?? false;
              });
            },
            activeColor: AppTheme.grey900,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
          // 선택된 날짜 범위 표시
          if (_startDate != null && _endDate != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: AppTheme.grey600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '선택: ${_startDate!.year}년 ${_startDate!.month}월 ${_startDate!.day}일 - ${_endDate!.year}년 ${_endDate!.month}월 ${_endDate!.day}일',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStep5() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '금액 정보',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          // Payment type tabs (면적 단가/시급/일급)
          Row(
            children: [
              _buildPriceTypeTab('면적 단가'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('시급'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('일급'),
            ],
          ),
          const SizedBox(height: 24),
          // Input fields based on selected type
          if (_priceType == '면적 단가') ...[
            // 면적 입력
            const Text(
              '작업 면적',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _areaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 2.5',
                suffix: const Text('ha (헥타르)'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _area = value;
                _calculateTotalAmount();
              },
            ),
            const SizedBox(height: 8),
            const Text(
              '1ha = 약 3,025평 = 10,000㎡',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.grey500,
              ),
            ),
            const SizedBox(height: 16),
            // ha당 단가 입력
            const Text(
              'ha당 작업 단가',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 500000',
                suffix: const Text('원/ha'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _price = value;
                _calculateTotalAmount();
              },
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              child: Row(
                children: const [
                  Icon(Icons.info_outline, size: 16, color: AppTheme.grey600),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '면적 기반 가격 책정은 농업 작업에서 가장 일반적입니다',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else if (_priceType == '시급') ...[
            const Text(
              '시간당 금액',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 15000',
                suffix: const Text('원'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _price = value;
                _calculateTotalAmount();
              },
            ),
            const SizedBox(height: 16),
            const Text(
              '예상 작업 시간',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _hoursController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 8',
                suffix: const Text('시간'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _hours = value;
                _calculateTotalAmount();
              },
            ),
          ] else if (_priceType == '일급') ...[
            const Text(
              '일당 금액',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 120000',
                suffix: const Text('원'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _price = value;
                _calculateTotalAmount();
              },
            ),
            const SizedBox(height: 16),
            const Text(
              '예상 작업 일수',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _countController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 3',
                suffix: const Text('일'),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                _count = value;
                _calculateTotalAmount();
              },
            ),
          ],
          // Total amount display
          if (_totalAmount > 0) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                border: Border.all(color: AppTheme.grey300, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '계산 내역',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey600,
                        ),
                      ),
                      Text(
                        _priceType == '시급'
                            ? '${_formatCurrency(double.tryParse(_priceController.text) ?? 0)} × ${_hoursController.text}시간'
                            : '${_formatCurrency(double.tryParse(_priceController.text) ?? 0)} × ${_countController.text}일',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: AppTheme.grey300),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '총 예상 금액',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.grey900,
                        ),
                      ),
                      Text(
                        _formatCurrency(_totalAmount),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPriceTypeTab(String type) {
    final isSelected = _priceType == type;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _priceType = type;
            // Clear controllers when switching tabs
            _priceController.clear();
            _hoursController.clear();
            _countController.clear();
            _totalAmount = 0;
            _price = '';
            _hours = '';
            _count = '';
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.grey900 : AppTheme.white,
            border: Border.all(
              color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            type,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppTheme.white : AppTheme.grey900,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep6() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '추가 정보',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '작업 설명',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            maxLines: 5,
            decoration: InputDecoration(
              hintText: '작업에 대한 상세 설명을 입력하세요',
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey300),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppTheme.grey900, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) => _description = value,
          ),
          const SizedBox(height: 24),
          const Text(
            '보조 도구 (선택사항)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              '소형 운반기',
              '작업용 장갑',
              '포장 도구',
              '측정 기구',
              '안전 장비',
              '기타',
            ].map((tool) {
              final isSelected = _selectedTools.contains(tool);
              return ChoiceChip(
                label: Text(tool),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedTools.add(tool);
                    } else {
                      _selectedTools.remove(tool);
                    }
                  });
                },
                selectedColor: AppTheme.grey900,
                labelStyle: TextStyle(
                  color: isSelected ? AppTheme.white : AppTheme.grey900,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                backgroundColor: AppTheme.white,
                side: BorderSide(
                  color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
                  width: isSelected ? 2 : 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text(
            '대행자 선호 (선택사항)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.grey300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                CheckboxListTile(
                  title: const Text(
                    '인근 지역 우선',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  subtitle: const Text(
                    '같은 지역 대행자를 우선 매칭',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                    ),
                  ),
                  value: _preferLocalPartner,
                  onChanged: (value) {
                    setState(() {
                      _preferLocalPartner = value ?? false;
                    });
                  },
                  activeColor: AppTheme.grey900,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const Divider(height: 1, color: AppTheme.grey300),
                CheckboxListTile(
                  title: const Text(
                    '경험 많은 작업자 선호',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  subtitle: const Text(
                    '평점 4.5 이상의 숙련자',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                    ),
                  ),
                  value: _preferExperienced,
                  onChanged: (value) {
                    setState(() {
                      _preferExperienced = value ?? false;
                    });
                  },
                  activeColor: AppTheme.grey900,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '제공 항목',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.grey300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                CheckboxListTile(
                  title: const Text(
                    '식사 제공',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  subtitle: const Text(
                    '작업자에게 식사를 제공합니다',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                    ),
                  ),
                  value: _provideMeals,
                  onChanged: (value) {
                    setState(() {
                      _provideMeals = value ?? false;
                    });
                  },
                  activeColor: AppTheme.grey900,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const Divider(height: 1, color: AppTheme.grey300),
                CheckboxListTile(
                  title: const Text(
                    '숙소 제공',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  subtitle: const Text(
                    '작업자에게 숙소를 제공합니다',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                    ),
                  ),
                  value: _provideAccommodation,
                  onChanged: (value) {
                    setState(() {
                      _provideAccommodation = value ?? false;
                    });
                  },
                  activeColor: AppTheme.grey900,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '현장 사진 첨부 (최대 3장)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(3, (index) {
              final hasPhoto = _photos[index] != null;
              return Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.only(right: index < 2 ? 12 : 0),
                decoration: BoxDecoration(
                  color: hasPhoto ? AppTheme.grey100 : AppTheme.white,
                  border: Border.all(
                    color: hasPhoto ? AppTheme.grey900 : AppTheme.grey300,
                    width: hasPhoto ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: InkWell(
                  onTap: () {
                    // TODO: Image picker 구현
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('사진 업로드 기능 (추후 구현)'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    setState(() {
                      if (hasPhoto) {
                        _photos[index] = null;
                      } else {
                        _photos[index] = 'photo_$index';
                      }
                    });
                  },
                  child: Center(
                    child: Icon(
                      hasPhoto
                          ? Icons.check_circle
                          : (index == 0 ? Icons.camera_alt : Icons.add),
                      size: 32,
                      color: hasPhoto ? AppTheme.grey900 : AppTheme.grey400,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStep7() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '요약',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '입력하신 내용을 확인하세요',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 24),
          _buildSummaryItem(
            '작업 종류',
            '${_title.isNotEmpty ? _title : '미입력'}\n${_selectedCategory ?? '미선택'}',
            0,
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          _buildSummaryItem(
            '위치',
            _address.isNotEmpty ? _address : '미입력',
            1,
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          _buildSummaryItem(
            '장비',
            _selectedEquipment.isNotEmpty ? _selectedEquipment.join(', ') : '미선택',
            2,
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          _buildSummaryItem(
            '일정',
            _startDate != null && _endDate != null
                ? '${_startDate!.year}-${_startDate!.month.toString().padLeft(2, '0')}-${_startDate!.day.toString().padLeft(2, '0')} ~ ${_endDate!.year}-${_endDate!.month.toString().padLeft(2, '0')}-${_endDate!.day.toString().padLeft(2, '0')}'
                : '미선택',
            3,
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '금액 정보',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  InkWell(
                    onTap: () => _goToStep(4),
                    child: const Row(
                      children: [
                        Text(
                          '수정',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.grey600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.edit, size: 16, color: AppTheme.grey600),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '금액 유형: $_priceType',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                  height: 1.5,
                ),
              ),
              Text(
                _buildPriceSummary(),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                  height: 1.5,
                ),
              ),
              if (_totalAmount > 0) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.grey100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '총 예상 금액',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.grey900,
                        ),
                      ),
                      Text(
                        _formatCurrency(_totalAmount),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          _buildSummaryItem(
            '추가 정보',
            '설명: ${_description.isNotEmpty ? _description : '미입력'}\n'
                '보조 도구: ${_selectedTools.isNotEmpty ? _selectedTools.join(', ') : '미선택'}\n'
                '대행자 선호: ${_preferLocalPartner || _preferExperienced ? '${_preferLocalPartner ? '인근 지역 우선' : ''}${_preferLocalPartner && _preferExperienced ? ', ' : ''}${_preferExperienced ? '경험자 선호' : ''}' : '미선택'}\n'
                '제공 항목: ${_provideMeals || _provideAccommodation ? '${_provideMeals ? '식사' : ''}${_provideMeals && _provideAccommodation ? ', ' : ''}${_provideAccommodation ? '숙소' : ''}' : '미선택'}\n'
                '사진: ${_photos.where((p) => p != null).length}장',
            5,
          ),
        ],
      ),
    );
  }

  String _buildPriceSummary() {
    if (_priceType == '시급') {
      final price = double.tryParse(_price) ?? 0;
      return '${_formatCurrency(price)} × $_hours시간 = ${_formatCurrency(_totalAmount)}';
    } else if (_priceType == '일급') {
      final price = double.tryParse(_price) ?? 0;
      return '${_formatCurrency(price)} × $_count일 = ${_formatCurrency(_totalAmount)}';
    }
    return '미입력';
  }

  Widget _buildSummaryItem(String title, String content, int step) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            InkWell(
              onTap: () => _goToStep(step),
              child: const Row(
                children: [
                  Text(
                    '수정',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.edit, size: 16, color: AppTheme.grey600),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.grey700,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.grey900,
                  side: const BorderSide(color: AppTheme.grey300),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '이전',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: _currentStep < _totalSteps - 1
                  ? _nextStep
                  : _completeRegistration,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                _currentStep < _totalSteps - 1 ? '다음' : '등록 완료',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
