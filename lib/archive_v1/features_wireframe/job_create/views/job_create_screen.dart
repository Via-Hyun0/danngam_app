import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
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
  DateTime? _rangeStart;
  DateTime? _rangeEnd;
  DateTime _focusedDay = DateTime.now();
  bool _flexibleSchedule = false; // 유연한 일정

  // Step 5: 규모 및 단가
  String _priceType = '면적 단가'; // 면적 단가, 시급·일급, 건당 단가
  String _timeWageSubtype = '시급'; // 시급 or 일급

  // Controllers for real-time calculation (만원 단위 입력)
  final TextEditingController _areaController = TextEditingController(); // 면적 (ha)
  final TextEditingController _areaPriceController = TextEditingController(); // 면적당 단가 (만원/ha)
  final TextEditingController _estimatedHoursController = TextEditingController(); // 예상 작업 시간

  final TextEditingController _hourlyWageController = TextEditingController(); // 시간당 단가 (만원/시간)
  final TextEditingController _workHoursController = TextEditingController(); // 작업 시간
  final TextEditingController _dailyWageController = TextEditingController(); // 일당 (만원/일)
  final TextEditingController _workDaysController = TextEditingController(); // 작업 일수

  final TextEditingController _perJobPriceController = TextEditingController(); // 건당 단가 (만원/건)
  final TextEditingController _jobEstimatedHoursController = TextEditingController(); // 건당 예상 시간 (참고)
  final TextEditingController _jobAreaController = TextEditingController(); // 건당 면적 (참고)

  // Calculated total amount (만원 단위)
  double _totalAmountManWon = 0;

  // 원 단위로 변환된 금액
  int get totalAmountWon => (_totalAmountManWon * 10000).toInt();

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
    '경운·정지': ['트랙터', '로터베이터', '쟁기/하로우', '도저 블레이드'],
    '파종·이식': ['이앙기', '파종기/정식기', '묘이식 로봇'],
    '방제·시비': ['무인항공방제기', '분무기/비료살포기', '동력살분기'],
    '재배·관리': ['제초기', '적과/적심 로봇', '순지르기 장비/전정기'],
    '수확·운반': ['콤바인', '감자·고구마 수확기', '이송로봇/트레일러'],
    '기타 지원': [],
  };

  // 장비 설명
  final Map<String, String> _equipmentDescriptions = {
    '트랙터': '다목적 농작업 기계, 다양한 부속 장비 운용 가능',
    '로터베이터': '파종 전 토양을 미세하게 정리하고 균일화하는 장비',
    '쟁기/하로우': '경운 및 토양 평탄화 작업에 사용되는 기계',
    '도저 블레이드': '농지 정리, 제방 조성 등 대형 토공 작업용 장비',
    '이앙기': '벼 모내기 자동화 장비, 일정 간격으로 균일 식재',
    '파종기/정식기': '밭작물 및 채소류 종자 또는 묘 이식 장비',
    '묘이식 로봇': '스마트팜용 자동 묘 이식 시스템',
    '무인항공방제기': '드론 기반 농약 및 비료 살포 장비',
    '분무기/비료살포기': '중·대형 밭작물 대상 살포 장비',
    '동력살분기': '소규모 농지용 휴대형 살포 장비',
    '제초기': '잡초 제거 및 논·밭 관리용 장비',
    '적과/적심 로봇': '과수의 품질 향상을 위한 생육 관리 로봇',
    '순지르기 장비/전정기': '채소 및 과수 전정·순 관리용 전동 장비',
    '콤바인': '곡물 수확 및 탈곡 통합형 장비',
    '감자·고구마 수확기': '뿌리작물 수확 전용 기계',
    '이송로봇/트레일러': '수확물 운반 및 하역 보조 장비',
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
    // Navigate to completion screen
    context.go('/job-create-complete');
  }

  @override
  void dispose() {
    _areaController.dispose();
    _areaPriceController.dispose();
    _estimatedHoursController.dispose();
    _hourlyWageController.dispose();
    _workHoursController.dispose();
    _dailyWageController.dispose();
    _workDaysController.dispose();
    _perJobPriceController.dispose();
    _jobEstimatedHoursController.dispose();
    _jobAreaController.dispose();
    super.dispose();
  }

  void _calculateTotalAmount() {
    double totalManWon = 0;

    if (_priceType == '면적 단가') {
      final area = double.tryParse(_areaController.text) ?? 0;
      final pricePerHa = double.tryParse(_areaPriceController.text) ?? 0;
      totalManWon = area * pricePerHa;
    } else if (_priceType == '시급·일급') {
      if (_timeWageSubtype == '시급') {
        final hours = double.tryParse(_workHoursController.text) ?? 0;
        final hourlyWage = double.tryParse(_hourlyWageController.text) ?? 0;
        totalManWon = hours * hourlyWage;
      } else {
        final days = double.tryParse(_workDaysController.text) ?? 0;
        final dailyWage = double.tryParse(_dailyWageController.text) ?? 0;
        totalManWon = days * dailyWage;
      }
    } else if (_priceType == '건당 단가') {
      totalManWon = double.tryParse(_perJobPriceController.text) ?? 0;
    }

    setState(() {
      _totalAmountManWon = totalManWon;
    });
  }

  // 만원 단위로 표시 (천 단위 구분 기호 포함)
  String _formatCurrencyManWon(double amountManWon) {
    final formatter = NumberFormat('#,##0.#');
    return '${formatter.format(amountManWon)}만원';
  }

  // 원 단위로 표시 (필요 시)
  String _formatCurrencyWon(int amountWon) {
    final formatter = NumberFormat('#,###');
    return '₩${formatter.format(amountWon)}';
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
          if (_currentStep > 0) _buildSummarySection(),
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

  Widget _buildSummarySection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.grey100,
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '작업',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
          Expanded(
            child: Text(
              _title.isNotEmpty && _selectedCategory != null
                  ? '$_title ($_selectedCategory)'
                  : _title.isNotEmpty
                      ? _title
                      : _selectedCategory ?? '-',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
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
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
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
              childAspectRatio: 1.5,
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
                        size: 28,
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
                      const SizedBox(height: 8),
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
    final equipmentList = _equipmentByCategory[_equipmentTab] ?? [];
    // itemCount: 일반 장비 + divider + 장비 없음 + 장비 요청 버튼
    final totalItems = equipmentList.length + 3;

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
            itemCount: totalItems,
            separatorBuilder: (context, index) {
              // divider 위치에서는 separator 없음
              if (index == equipmentList.length - 1) {
                return const SizedBox.shrink();
              }
              return const SizedBox(height: 8);
            },
            itemBuilder: (context, index) {
              // 일반 장비
              if (index < equipmentList.length) {
                final equipment = equipmentList[index];
                final isSelected = _selectedEquipment.contains(equipment);
                final isDisabled = _noEquipmentNeeded;

                return InkWell(
                  onTap: isDisabled ? null : () {
                    setState(() {
                      if (isSelected) {
                        _selectedEquipment.remove(equipment);
                      } else {
                        if (_selectedEquipment.length < 2) {
                          _selectedEquipment.add(equipment);
                          _noEquipmentNeeded = false;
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
              }

              // Divider
              if (index == equipmentList.length) {
                return Column(
                  children: const [
                    SizedBox(height: 16),
                    Divider(color: AppTheme.grey300, thickness: 1),
                    SizedBox(height: 16),
                  ],
                );
              }

              // 장비 없음
              if (index == equipmentList.length + 1) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _noEquipmentNeeded = !_noEquipmentNeeded;
                      if (_noEquipmentNeeded) {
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
                                '장비 없이 인력 중심으로 수행하는 작업 (선택 시 다른 항목 비활성화)',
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

              // 장비 요청 버튼
              return Padding(
                padding: const EdgeInsets.only(top: 8),
                child: OutlinedButton.icon(
                  onPressed: () async {
                    await RequestEquipmentDialog.show(context);
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                  label: const Text('목록에 없는 장비를 요청해주세요 (검토 후 추가 반영됩니다)'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.grey900,
                    side: const BorderSide(color: AppTheme.grey300),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.centerLeft,
                  ),
                ),
              );
            },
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
          // 인라인 달력 위젯
          Container(
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.grey300),
            ),
            padding: const EdgeInsets.all(20),
            child: TableCalendar(
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(const Duration(days: 365)),
              focusedDay: _focusedDay,
              locale: 'ko_KR',
              rangeStartDay: _rangeStart,
              rangeEndDay: _rangeEnd,
              rangeSelectionMode: RangeSelectionMode.toggledOn,
              selectedDayPredicate: (day) {
                return isSameDay(_rangeStart, day) || isSameDay(_rangeEnd, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;

                  // 범위 선택 로직
                  if (_rangeStart == null || _rangeEnd != null) {
                    // 시작일 선택 (또는 재선택)
                    _rangeStart = selectedDay;
                    _rangeEnd = null;
                  } else if (selectedDay.isBefore(_rangeStart!)) {
                    // 시작일보다 이전 날짜를 선택하면 시작일로 설정
                    _rangeStart = selectedDay;
                    _rangeEnd = null;
                  } else {
                    // 종료일 선택
                    _rangeEnd = selectedDay;
                  }
                });
              },
              onRangeSelected: (start, end, focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;
                  _rangeStart = start;
                  _rangeEnd = end;
                });
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              // 헤더 스타일
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
                leftChevronIcon: Icon(Icons.chevron_left, color: AppTheme.grey900),
                rightChevronIcon: Icon(Icons.chevron_right, color: AppTheme.grey900),
              ),
              // 요일 헤더 스타일
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey700,
                ),
                weekendStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey700,
                ),
              ),
              // 달력 셀 스타일
              calendarStyle: CalendarStyle(
                // 오늘 날짜
                todayDecoration: BoxDecoration(
                  color: AppTheme.grey300,
                  shape: BoxShape.circle,
                ),
                todayTextStyle: const TextStyle(
                  color: AppTheme.grey900,
                  fontWeight: FontWeight.w600,
                ),
                // 선택된 날짜 (시작/종료일)
                selectedDecoration: const BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: const TextStyle(
                  color: AppTheme.white,
                  fontWeight: FontWeight.w600,
                ),
                // 범위 내 날짜
                rangeStartDecoration: const BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                ),
                rangeEndDecoration: const BoxDecoration(
                  color: AppTheme.grey900,
                  shape: BoxShape.circle,
                ),
                rangeHighlightColor: AppTheme.grey200,
                withinRangeTextStyle: const TextStyle(
                  color: AppTheme.grey900,
                ),
                // 일반 날짜
                defaultTextStyle: const TextStyle(
                  color: AppTheme.grey900,
                ),
                weekendTextStyle: const TextStyle(
                  color: AppTheme.grey900,
                ),
                // 비활성 날짜 (다른 달, 과거)
                outsideTextStyle: const TextStyle(
                  color: AppTheme.grey400,
                ),
                disabledTextStyle: const TextStyle(
                  color: AppTheme.grey400,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // 선택된 날짜 범위 표시
          if (_rangeStart != null && _rangeEnd != null) ...[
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
                      '선택: ${_rangeStart!.month}월 ${_rangeStart!.day}일 - ${_rangeEnd!.month}월 ${_rangeEnd!.day}일',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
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
          const SizedBox(height: 16),
          // Payment type tabs (면적 단가 / 시급·일급 / 건당 단가)
          Row(
            children: [
              _buildPriceTypeTab('면적 단가', '(ha당)'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('시급·일급', '(시간당·일당)'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('건당 단가', null),
            ],
          ),
          const SizedBox(height: 16),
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
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '1.5',
                suffix: const Text('ha'),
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
              onChanged: (value) => _calculateTotalAmount(),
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
            // ha당 단가 입력 (만원 단위)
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
              controller: _areaPriceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '25',
                suffix: const Text('만원 / ha'),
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
              onChanged: (value) => _calculateTotalAmount(),
            ),
            const SizedBox(height: 16),
            // 예상 작업 시간 (숫자)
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
              controller: _estimatedHoursController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '4',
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
            ),
          ] else if (_priceType == '시급·일급') ...[
            // 시급/일급 선택 라디오 버튼
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('시급'),
                    value: '시급',
                    groupValue: _timeWageSubtype,
                    activeColor: AppTheme.grey900,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() {
                        _timeWageSubtype = value!;
                        _hourlyWageController.clear();
                        _workHoursController.clear();
                        _dailyWageController.clear();
                        _workDaysController.clear();
                        _calculateTotalAmount();
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('일급'),
                    value: '일급',
                    groupValue: _timeWageSubtype,
                    activeColor: AppTheme.grey900,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() {
                        _timeWageSubtype = value!;
                        _hourlyWageController.clear();
                        _workHoursController.clear();
                        _dailyWageController.clear();
                        _workDaysController.clear();
                        _calculateTotalAmount();
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_timeWageSubtype == '시급') ...[
              // 시간당 단가
              const Text(
                '시간당 단가',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _hourlyWageController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '1.5',
                  suffix: const Text('만원 / 시간'),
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
                onChanged: (value) => _calculateTotalAmount(),
              ),
              const SizedBox(height: 16),
              // 작업 시간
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
                controller: _workHoursController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '8',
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
                onChanged: (value) => _calculateTotalAmount(),
              ),
            ] else ...[
              // 일당
              const Text(
                '일당',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _dailyWageController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '12',
                  suffix: const Text('만원 / 일'),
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
                onChanged: (value) => _calculateTotalAmount(),
              ),
              const SizedBox(height: 16),
              // 작업 일수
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
                controller: _workDaysController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '3',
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
                onChanged: (value) => _calculateTotalAmount(),
              ),
            ],
          ] else if (_priceType == '건당 단가') ...[
            // 건당 단가
            const Text(
              '건당 단가',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _perJobPriceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '50',
                suffix: const Text('만원 / 건'),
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
              onChanged: (value) => _calculateTotalAmount(),
            ),
            const SizedBox(height: 16),
            // 예상 작업 시간 (참고용)
            const Text(
              '예상 작업 시간 (참고)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _jobEstimatedHoursController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '4',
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
            ),
            const SizedBox(height: 16),
            // 작업 면적 (참고용)
            const Text(
              '작업 면적 (참고)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _jobAreaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '1.5',
                suffix: const Text('ha'),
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
            ),
          ],
          // Total amount display (만원 단위)
          if (_totalAmountManWon > 0) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.grey800,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '총 예상 금액',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.white,
                    ),
                  ),
                  Text(
                    _formatCurrencyManWon(_totalAmountManWon),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          // 공통 안내 문구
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
                    '입력한 기준에 따라 총 예상 금액이 계산됩니다',
                    style: TextStyle(
                      fontSize: 12,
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

  Widget _buildPriceTypeTab(String type, String? subtitle) {
    final isSelected = _priceType == type;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _priceType = type;
            // Clear all controllers when switching tabs
            _areaController.clear();
            _areaPriceController.clear();
            _estimatedHoursController.clear();
            _hourlyWageController.clear();
            _workHoursController.clear();
            _dailyWageController.clear();
            _workDaysController.clear();
            _perJobPriceController.clear();
            _jobEstimatedHoursController.clear();
            _jobAreaController.clear();
            _totalAmountManWon = 0;
          });
        },
        child: Container(
          height: 43,
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.grey900 : AppTheme.white,
            border: Border.all(
              color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                type,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppTheme.white : AppTheme.grey900,
                ),
                textAlign: TextAlign.center,
              ),
              if (subtitle != null) ...[
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: isSelected ? AppTheme.grey300 : AppTheme.grey600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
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
            '최종 검토',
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

          // 카드 1: 기본 정보
          _SummaryCard(
            title: '기본 정보',
            stepToEdit: 0,
            children: [
              _SummaryRow(
                label: '작업명',
                value: _title.isNotEmpty ? _title : '미입력',
              ),
              _SummaryRow(
                label: '카테고리',
                value: _selectedCategory ?? '미선택',
                showDivider: false,
              ),
            ],
          ),

          // 카드 2: 위치 및 일정
          _SummaryCard(
            title: '위치 및 일정',
            stepToEdit: 1,
            children: [
              _SummaryRow(
                label: '작업 위치',
                value: _address.isNotEmpty ? _address : '미입력',
              ),
              // 필요 기계 (인라인 편집 링크 포함)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '필요 기계',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            _selectedEquipment.isNotEmpty
                                ? _selectedEquipment.join(', ')
                                : '미선택',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey900,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () => _goToStep(2),
                          child: const Text(
                            '수정',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: AppTheme.grey200),
              const SizedBox(height: 12),
              _SummaryRow(
                label: '작업 기간',
                value: _rangeStart != null && _rangeEnd != null
                    ? _formatDateRange(_rangeStart!, _rangeEnd!)
                    : '미선택',
              ),
              _SummaryRow(
                label: '일정 조정',
                value: _flexibleSchedule ? '유연함' : '고정',
                showDivider: false,
              ),
            ],
          ),

          // 카드 3: 규모 및 단가
          _SummaryCard(
            title: '규모 및 단가',
            stepToEdit: 4,
            children: [
              _SummaryRow(
                label: '단가 기준',
                value: _priceType,
              ),
              ..._buildPriceDetails(),
            ],
          ),

          // 카드 4: 추가 정보
          _SummaryCard(
            title: '추가 정보',
            stepToEdit: 5,
            children: [
              _SummaryRow(
                label: '제공 항목',
                value: _buildProvisionsText(),
              ),
              _SummaryRow(
                label: '첨부 사진',
                value: '${_photos.where((p) => p != null).length}장',
                showDivider: false,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 제공 항목 텍스트 생성
  String _buildProvisionsText() {
    final provisions = <String>[];
    if (_provideMeals) provisions.add('식사');
    if (_provideAccommodation) provisions.add('숙소');
    return provisions.isNotEmpty ? provisions.join(', ') : '미제공';
  }

  // 가격 상세 정보 생성
  List<Widget> _buildPriceDetails() {
    final details = <Widget>[];

    if (_priceType == '면적 단가') {
      if (_areaController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '작업 면적',
          value: '${_areaController.text} ha',
        ));
      }
      if (_areaPriceController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '면적당 단가',
          value: '${_areaPriceController.text}만원 / ha',
        ));
      }
      if (_estimatedHoursController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '예상 작업 시간',
          value: '${_estimatedHoursController.text}시간',
        ));
      }
    } else if (_priceType == '시급·일급') {
      if (_timeWageSubtype == '시급') {
        if (_workHoursController.text.isNotEmpty) {
          details.add(_SummaryRow(
            label: '작업 시간',
            value: '${_workHoursController.text}시간',
          ));
        }
        if (_hourlyWageController.text.isNotEmpty) {
          details.add(_SummaryRow(
            label: '시간당 단가',
            value: '${_hourlyWageController.text}만원 / 시간',
          ));
        }
      } else {
        if (_workDaysController.text.isNotEmpty) {
          details.add(_SummaryRow(
            label: '작업 일수',
            value: '${_workDaysController.text}일',
          ));
        }
        if (_dailyWageController.text.isNotEmpty) {
          details.add(_SummaryRow(
            label: '일당',
            value: '${_dailyWageController.text}만원 / 일',
          ));
        }
      }
    } else if (_priceType == '건당 단가') {
      if (_perJobPriceController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '건당 단가',
          value: '${_perJobPriceController.text}만원 / 건',
        ));
      }
      if (_jobEstimatedHoursController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '예상 시간 (참고)',
          value: '${_jobEstimatedHoursController.text}시간',
        ));
      }
      if (_jobAreaController.text.isNotEmpty) {
        details.add(_SummaryRow(
          label: '면적 (참고)',
          value: '${_jobAreaController.text} ha',
        ));
      }
    }

    // 총 예상 금액 (특별 스타일링)
    if (_totalAmountManWon > 0) {
      details.add(
        Column(
          children: [
            const Divider(height: 1, thickness: 2, color: AppTheme.grey300),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '총 예상 금액',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.grey900,
                  ),
                ),
                Text(
                  _formatCurrencyManWon(_totalAmountManWon),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return details;
  }

  String _buildPriceSummary() {
    if (_priceType == '면적 단가') {
      final area = _areaController.text;
      final price = _areaPriceController.text;
      if (area.isNotEmpty && price.isNotEmpty) {
        return '$area ha × $price만원/ha = ${_formatCurrencyManWon(_totalAmountManWon)}';
      }
    } else if (_priceType == '시급·일급') {
      if (_timeWageSubtype == '시급') {
        final hours = _workHoursController.text;
        final wage = _hourlyWageController.text;
        if (hours.isNotEmpty && wage.isNotEmpty) {
          return '$hours시간 × $wage만원/시간 = ${_formatCurrencyManWon(_totalAmountManWon)}';
        }
      } else {
        final days = _workDaysController.text;
        final wage = _dailyWageController.text;
        if (days.isNotEmpty && wage.isNotEmpty) {
          return '$days일 × $wage만원/일 = ${_formatCurrencyManWon(_totalAmountManWon)}';
        }
      }
    } else if (_priceType == '건당 단가') {
      final price = _perJobPriceController.text;
      if (price.isNotEmpty) {
        return '건당 ${_formatCurrencyManWon(_totalAmountManWon)}';
      }
    }
    return '미입력';
  }

  // 날짜 포맷 헬퍼 (2024.11.10 형식)
  String _formatDate(DateTime date) {
    return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }

  // 날짜 범위 포맷 (2024.11.10 - 11.12 형식)
  String _formatDateRange(DateTime start, DateTime end) {
    if (start.year == end.year && start.month == end.month) {
      return '${_formatDate(start)} - ${end.day.toString().padLeft(2, '0')}';
    } else if (start.year == end.year) {
      return '${_formatDate(start)} - ${end.month}.${end.day.toString().padLeft(2, '0')}';
    } else {
      return '${_formatDate(start)} - ${_formatDate(end)}';
    }
  }

  // 카드 기반 요약 위젯
  Widget _SummaryCard({
    required String title,
    required int stepToEdit,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border.all(color: AppTheme.grey300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 헤더: 제목 + 편집 링크
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey600,
                ),
              ),
              InkWell(
                onTap: () => _goToStep(stepToEdit),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '수정',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.edit_outlined, size: 14, color: AppTheme.grey900),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 콘텐츠
          ...children,
        ],
      ),
    );
  }

  // 행 기반 라벨-값 쌍
  Widget _SummaryRow({
    required String label,
    required String value,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.grey600,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppTheme.grey200),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return SafeArea(
      top: false,
      child: Container(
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
      ),
    );
  }
}
