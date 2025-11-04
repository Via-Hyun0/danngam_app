import 'package:flutter/material.dart';

class JobCreateScreen extends StatefulWidget {
  const JobCreateScreen({super.key});

  @override
  State<JobCreateScreen> createState() => _JobCreateScreenState();
}

class _JobCreateScreenState extends State<JobCreateScreen> {
  int _currentStep = 0;

  // Form data
  String? _selectedJobType;
  String? _selectedLocation;
  DateTime? _startDate;
  DateTime? _endDate;
  String _description = '';
  String _budget = '';

  final List<String> _jobTypes = ['경운 작업', '이앙 작업', '방제 작업', '수확 작업', '기타'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 등록'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 4) {
            setState(() => _currentStep++);
          } else {
            _submitJob();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep--);
          } else {
            Navigator.pop(context);
          }
        },
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  child: Text(_currentStep == 4 ? '등록하기' : '다음'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: details.onStepCancel,
                  child: Text(_currentStep == 0 ? '취소' : '이전'),
                ),
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('작업 유형'),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
            content: _buildStep1(),
          ),
          Step(
            title: const Text('위치'),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
            content: _buildStep2(),
          ),
          Step(
            title: const Text('일정'),
            isActive: _currentStep >= 2,
            state: _currentStep > 2 ? StepState.complete : StepState.indexed,
            content: _buildStep3(),
          ),
          Step(
            title: const Text('작업 조건'),
            isActive: _currentStep >= 3,
            state: _currentStep > 3 ? StepState.complete : StepState.indexed,
            content: _buildStep4(),
          ),
          Step(
            title: const Text('희망 금액'),
            isActive: _currentStep >= 4,
            state: _currentStep > 4 ? StepState.complete : StepState.indexed,
            content: _buildStep5(),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('어떤 작업이 필요하신가요?'),
        const SizedBox(height: 16),
        ...List.generate(_jobTypes.length, (index) {
          final type = _jobTypes[index];
          return RadioListTile<String>(
            title: Text(type),
            value: type,
            groupValue: _selectedJobType,
            onChanged: (value) {
              setState(() {
                _selectedJobType = value;
              });
            },
          );
        }),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('작업 위치를 선택해주세요'),
        const SizedBox(height: 16),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_outlined, size: 48, color: Colors.grey[600]),
                const SizedBox(height: 8),
                Text(
                  '지도 선택',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () {
            setState(() {
              _selectedLocation = '경기 이천시 신둔면';
            });
          },
          icon: const Icon(Icons.location_on_outlined),
          label: Text(_selectedLocation ?? '위치 선택하기'),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('작업 일정을 선택해주세요'),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () async {
            final result = await showDateRangePicker(
              context: context,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (result != null) {
              setState(() {
                _startDate = result.start;
                _endDate = result.end;
              });
            }
          },
          icon: const Icon(Icons.calendar_today_outlined),
          label: Text(
            _startDate == null
                ? '날짜 선택하기'
                : '${_startDate!.month}/${_startDate!.day} ~ ${_endDate!.month}/${_endDate!.day}',
          ),
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('작업 조건을 입력해주세요'),
        const SizedBox(height: 16),
        TextField(
          decoration: const InputDecoration(
            labelText: '작업 설명',
            hintText: '예: 논 5,000평 경운 작업 필요합니다',
          ),
          maxLines: 3,
          onChanged: (value) {
            _description = value;
          },
        ),
      ],
    );
  }

  Widget _buildStep5() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('희망 금액을 입력해주세요'),
        const SizedBox(height: 16),
        TextField(
          decoration: const InputDecoration(
            labelText: '희망 금액',
            hintText: '예: 500000',
            suffix: Text('원'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _budget = value;
          },
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '입력하신 정보',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 8),
              Text('작업 유형: ${_selectedJobType ?? '-'}'),
              Text('위치: ${_selectedLocation ?? '-'}'),
              Text('일정: ${_startDate != null ? '${_startDate!.month}/${_startDate!.day} ~ ${_endDate!.month}/${_endDate!.day}' : '-'}'),
              Text('설명: ${_description.isEmpty ? '-' : _description}'),
              Text('희망 금액: ${_budget.isEmpty ? '-' : '$_budget원'}'),
            ],
          ),
        ),
      ],
    );
  }

  void _submitJob() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('작업이 등록되었습니다')),
    );
    Navigator.pop(context);
  }
}
