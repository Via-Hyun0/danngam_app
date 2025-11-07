import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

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

  // Step 4: 일정 선택
  DateTime? _startDate;
  DateTime? _endDate;

  // Step 5: 규모 및 단가
  String _priceType = '면적 단가';
  String _area = '';
  String _hours = '';
  String _count = '';
  String _price = '';

  // Step 6: 추가 정보
  String _description = '';
  String _tools = '';
  String _preferences = '';

  final List<String> _categories = [
    '경운·정지',
    '파종·이식',
    '방제·시비',
    '재배·관리',
    '수확·운반',
    '기타 지원',
  ];

  final Map<String, List<String>> _equipmentByCategory = {
    '경운·정지': ['트랙터 (70마력)', '트랙터 (100마력)', '로터베이터', '쟁기'],
    '파종·이식': ['이앙기', '파종기', '트랜스플랜터', '감자심기'],
    '방제·시비': ['방제기 (SS기)', '드론 방제', '비료살포기', '분무기'],
    '재배·관리': ['예초기', '멀칭기', '제초기', '전정가위'],
    '수확·운반': ['콤바인', '수확기', '운반차', '지게차'],
    '기타 지원': ['건조기', '탈곡기', '선별기', '포장기'],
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
              hintText: '작업 제목을 입력하세요',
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
              childAspectRatio: 2.5,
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
                    category,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppTheme.white : AppTheme.grey900,
                    ),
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
          TextField(
            decoration: InputDecoration(
              hintText: '예: 경기도 이천시 모가면',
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
              suffixIcon: const Icon(Icons.search, color: AppTheme.grey600),
            ),
            onChanged: (value) => _address = value,
          ),
          const SizedBox(height: 16),
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.grey300),
            ),
            alignment: Alignment.center,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map, size: 48, color: AppTheme.grey400),
                SizedBox(height: 8),
                Text(
                  '지도 영역',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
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
                '최대 2개까지 선택 가능 (${_selectedEquipment.length}/2)',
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
            itemCount: _equipmentByCategory[_equipmentTab]?.length ?? 0,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final equipment = _equipmentByCategory[_equipmentTab]![index];
              final isSelected = _selectedEquipment.contains(equipment);
              return InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedEquipment.remove(equipment);
                    } else {
                      if (_selectedEquipment.length < 2) {
                        _selectedEquipment.add(equipment);
                      }
                    }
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
                  child: Row(
                    children: [
                      Icon(
                        Icons.agriculture,
                        color: isSelected ? AppTheme.white : AppTheme.grey600,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          equipment,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? AppTheme.white : AppTheme.grey900,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: AppTheme.white,
                        ),
                    ],
                  ),
                ),
              );
            },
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
            '규모 및 단가',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.black,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildPriceTypeTab('면적 단가'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('시간 단가'),
              const SizedBox(width: 8),
              _buildPriceTypeTab('건당 단가'),
            ],
          ),
          const SizedBox(height: 24),
          if (_priceType == '면적 단가') ...[
            const Text(
              '작업 면적 (ha)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 2.5',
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
              onChanged: (value) => _area = value,
            ),
            const SizedBox(height: 16),
            const Text(
              'ha당 단가 (원)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 500000',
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
              onChanged: (value) => _price = value,
            ),
          ] else if (_priceType == '시간 단가') ...[
            const Text(
              '작업 시간 (시간)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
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
              onChanged: (value) => _hours = value,
            ),
            const SizedBox(height: 16),
            const Text(
              '시간당 단가 (원)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 50000',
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
              onChanged: (value) => _price = value,
            ),
          ] else ...[
            const Text(
              '작업 건수',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 1',
                suffix: const Text('건'),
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
              onChanged: (value) => _count = value,
            ),
            const SizedBox(height: 16),
            const Text(
              '건당 단가 (원)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '예: 1000000',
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
              onChanged: (value) => _price = value,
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
            '보조 도구',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: '예: 톱, 사다리, 안전 장비 등',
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
            onChanged: (value) => _tools = value,
          ),
          const SizedBox(height: 24),
          const Text(
            '선호 조건',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: '예: 경력 3년 이상, 주말 작업 가능자 우대',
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
            onChanged: (value) => _preferences = value,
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
          _buildSummaryItem(
            '규모 및 단가',
            _buildPriceSummary(),
            4,
          ),
          const Divider(color: AppTheme.grey300, height: 32),
          _buildSummaryItem(
            '추가 정보',
            '설명: ${_description.isNotEmpty ? _description : '미입력'}\n'
                '보조 도구: ${_tools.isNotEmpty ? _tools : '미입력'}\n'
                '선호 조건: ${_preferences.isNotEmpty ? _preferences : '미입력'}',
            5,
          ),
        ],
      ),
    );
  }

  String _buildPriceSummary() {
    if (_priceType == '면적 단가') {
      return '면적: ${_area.isNotEmpty ? _area : '0'}ha\n단가: ${_price.isNotEmpty ? _price : '0'}원/ha';
    } else if (_priceType == '시간 단가') {
      return '시간: ${_hours.isNotEmpty ? _hours : '0'}시간\n단가: ${_price.isNotEmpty ? _price : '0'}원/시간';
    } else {
      return '건수: ${_count.isNotEmpty ? _count : '0'}건\n단가: ${_price.isNotEmpty ? _price : '0'}원/건';
    }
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
