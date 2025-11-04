import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/core/constants/crops.dart';

class JobCreateScreen extends StatefulWidget {
  const JobCreateScreen({super.key});

  @override
  State<JobCreateScreen> createState() => _JobCreateScreenState();
}

class _JobCreateScreenState extends State<JobCreateScreen> {
  int _currentStep = 0;

  // Form data
  Crop? _selectedCrop; // 선택된 작물
  FieldType? _fieldType; // 경작지 유형 (작물 선택 시 자동 설정)
  String? _selectedJobType;
  String? _selectedLocation;
  DateTime? _startDate;
  DateTime? _endDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  String _description = '';
  String _budget = '';
  double? _area; // 평수
  PaymentType _paymentType = PaymentType.daily;
  List<String> _requirements = []; // 필수 요청사항
  final TextEditingController _requirementController = TextEditingController();

  @override
  void dispose() {
    _requirementController.dispose();
    super.dispose();
  }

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
          if (_currentStep < 5) {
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
                Expanded(
                  child: ElevatedButton(
                    onPressed: details.onStepContinue,
                    child: Text(_currentStep == 5 ? '등록하기' : '다음'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: details.onStepCancel,
                    child: Text(_currentStep == 0 ? '취소' : '이전'),
                  ),
                ),
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('작물 선택'),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
            content: _buildStep0(),
          ),
          Step(
            title: const Text('작업 유형'),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
            content: _buildStep1(),
          ),
          Step(
            title: const Text('위치'),
            isActive: _currentStep >= 2,
            state: _currentStep > 2 ? StepState.complete : StepState.indexed,
            content: _buildStep2(),
          ),
          Step(
            title: const Text('일정'),
            isActive: _currentStep >= 3,
            state: _currentStep > 3 ? StepState.complete : StepState.indexed,
            content: _buildStep3(),
          ),
          Step(
            title: const Text('작업 조건'),
            isActive: _currentStep >= 4,
            state: _currentStep > 4 ? StepState.complete : StepState.indexed,
            content: _buildStep4(),
          ),
          Step(
            title: const Text('희망 금액'),
            isActive: _currentStep >= 5,
            state: _currentStep > 5 ? StepState.complete : StepState.indexed,
            content: _buildStep5(),
          ),
        ],
      ),
    );
  }

  Widget _buildStep0() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '어떤 작물을 재배하시나요?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 24),
        // 식량작물
        _buildCropCategoryButton(
          CropCategory.grain,
          Icons.grass,
        ),
        const SizedBox(height: 12),
        // 채소류
        _buildCropCategoryButton(
          CropCategory.vegetable,
          Icons.eco,
        ),
        const SizedBox(height: 12),
        // 과실류
        _buildCropCategoryButton(
          CropCategory.fruit,
          Icons.park,
        ),
        if (_selectedCrop != null) ...[
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          // 선택된 작물 표시
          Row(
            children: [
              Icon(Icons.check_circle, color: Colors.grey[700], size: 20),
              const SizedBox(width: 8),
              Text(
                '선택된 작물: ${_selectedCrop!.name}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // 경작지 선택 (수정 가능)
          const Text(
            '경작지 유형',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            '기본값: ${_selectedCrop!.fieldType.displayName} (변경 가능)',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 12),
          // 논/밭/과수원 선택
          RadioListTile<FieldType>(
            title: const Text('논'),
            subtitle: Text(
              '예: 벼, 논콩 등',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            value: FieldType.paddy,
            groupValue: _fieldType,
            onChanged: (value) {
              setState(() {
                _fieldType = value;
                _selectedJobType = null; // 작업 유형 초기화
              });
            },
            contentPadding: EdgeInsets.zero,
          ),
          RadioListTile<FieldType>(
            title: const Text('밭'),
            subtitle: Text(
              '예: 콩, 고구마, 배추, 고추 등',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            value: FieldType.field,
            groupValue: _fieldType,
            onChanged: (value) {
              setState(() {
                _fieldType = value;
                _selectedJobType = null;
              });
            },
            contentPadding: EdgeInsets.zero,
          ),
          RadioListTile<FieldType>(
            title: const Text('과수원'),
            subtitle: Text(
              '예: 사과, 배, 포도 등',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            value: FieldType.orchard,
            groupValue: _fieldType,
            onChanged: (value) {
              setState(() {
                _fieldType = value;
                _selectedJobType = null;
              });
            },
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ],
    );
  }

  Widget _buildCropCategoryButton(CropCategory category, IconData icon) {
    return OutlinedButton(
      onPressed: () => _showCropSelectionBottomSheet(category),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.all(16),
        alignment: Alignment.centerLeft,
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.grey[700]),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.displayName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[900],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[600]),
        ],
      ),
    );
  }

  void _showCropSelectionBottomSheet(CropCategory category) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final crops = Crops.getByCategory(category);
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${category.displayName} 선택',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: crops.map((crop) {
                    return RadioListTile<String>(
                      value: crop.id,
                      groupValue: _selectedCrop?.id,
                      onChanged: (value) {
                        setState(() {
                          _selectedCrop = crop;
                          _fieldType = crop.fieldType;
                          // 작업 유형 초기화 (경작지 변경 시)
                          _selectedJobType = null;
                        });
                        Navigator.pop(context);
                      },
                      title: Text(crop.name),
                      subtitle: Text('(${crop.fieldType.displayName})'),
                      contentPadding: EdgeInsets.zero,
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStep1() {
    // 작물이 선택되지 않았다면 안내 메시지
    if (_selectedCrop == null || _fieldType == null) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('작물을 먼저 선택해주세요'),
        ],
      );
    }

    final tasks = TasksByFieldType.getTasksForFieldType(_fieldType!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('어떤 작업이 필요하신가요?'),
        const SizedBox(height: 8),
        // 선택된 작물 표시
        Chip(
          avatar: Icon(Icons.agriculture, size: 18, color: Colors.grey[700]),
          label: Text('${_selectedCrop!.name} (${_fieldType!.displayName})'),
          backgroundColor: Colors.grey[200],
        ),
        const SizedBox(height: 16),
        ...List.generate(tasks.length, (index) {
          final type = tasks[index];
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
        const SizedBox(height: 24),
        const Text('작업 시간을 선택해주세요'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  final result = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (result != null) {
                    setState(() {
                      _startTime = result;
                    });
                  }
                },
                icon: const Icon(Icons.access_time),
                label: Text(_startTime == null ? '시작 시간' : _startTime!.format(context)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  final result = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (result != null) {
                    setState(() {
                      _endTime = result;
                    });
                  }
                },
                icon: const Icon(Icons.access_time),
                label: Text(_endTime == null ? '종료 시간' : _endTime!.format(context)),
              ),
            ),
          ],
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
        // 평수 입력
        TextField(
          decoration: const InputDecoration(
            labelText: '작업 평수',
            hintText: '예: 5000',
            suffix: Text('평'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _area = double.tryParse(value);
          },
        ),
        const SizedBox(height: 20),
        // 필수 요청사항
        const Text(
          '필수 요청사항',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _requirementController,
          decoration: InputDecoration(
            labelText: '요청사항 입력',
            hintText: '예: 친환경 방제, 당일 작업',
            suffixIcon: IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () {
                if (_requirementController.text.isNotEmpty) {
                  setState(() {
                    _requirements.add(_requirementController.text);
                    _requirementController.clear();
                  });
                }
              },
            ),
          ),
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              setState(() {
                _requirements.add(value);
                _requirementController.clear();
              });
            }
          },
        ),
        const SizedBox(height: 12),
        // 태그 목록
        if (_requirements.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _requirements.map((req) {
              return Chip(
                label: Text(req),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () {
                  setState(() {
                    _requirements.remove(req);
                  });
                },
              );
            }).toList(),
          ),
        const SizedBox(height: 20),
        // 작업 설명
        TextField(
          decoration: const InputDecoration(
            labelText: '작업 설명',
            hintText: '예: 논 경운 작업 필요합니다',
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('희망 금액을 입력해주세요'),
        const SizedBox(height: 16),
        // 시급/일급 선택
        SegmentedButton<PaymentType>(
          segments: const [
            ButtonSegment(
              value: PaymentType.hourly,
              label: Text('시급'),
              icon: Icon(Icons.access_time),
            ),
            ButtonSegment(
              value: PaymentType.daily,
              label: Text('일급'),
              icon: Icon(Icons.calendar_today),
            ),
          ],
          selected: {_paymentType},
          onSelectionChanged: (Set<PaymentType> newSelection) {
            setState(() {
              _paymentType = newSelection.first;
            });
          },
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            labelText: '희망 금액',
            hintText: _paymentType == PaymentType.hourly ? '예: 20000' : '예: 500000',
            suffix: Text(_paymentType == PaymentType.hourly ? '원/시간' : '원/일'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _budget = value;
          },
        ),
        const SizedBox(height: 24),
        // 입력하신 정보 (확대)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_outline, size: 20, color: Colors.grey[700]),
                  const SizedBox(width: 8),
                  Text(
                    '입력하신 정보',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[900],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: Colors.grey[300]),
              const SizedBox(height: 12),
              _buildInfoRow('작물', _selectedCrop?.name ?? '-'),
              const SizedBox(height: 12),
              _buildInfoRow('경작지', _fieldType?.displayName ?? '-'),
              const SizedBox(height: 12),
              _buildInfoRow('작업 유형', _selectedJobType ?? '-'),
              const SizedBox(height: 12),
              _buildInfoRow('위치', _selectedLocation ?? '-'),
              const SizedBox(height: 12),
              _buildInfoRow(
                '일정',
                _startDate != null
                    ? '${_startDate!.month}/${_startDate!.day} ~ ${_endDate!.month}/${_endDate!.day}'
                    : '-',
              ),
              const SizedBox(height: 12),
              _buildInfoRow(
                '시간',
                _startTime != null && _endTime != null
                    ? '${_startTime!.format(context)} ~ ${_endTime!.format(context)}'
                    : '-',
              ),
              const SizedBox(height: 12),
              _buildInfoRow('작업 평수', _area != null ? '${_area!.toStringAsFixed(0)}평' : '-'),
              const SizedBox(height: 12),
              _buildInfoRow(
                '필수 요청사항',
                _requirements.isEmpty ? '-' : _requirements.join(', '),
              ),
              const SizedBox(height: 12),
              _buildInfoRow('설명', _description.isEmpty ? '-' : _description),
              const SizedBox(height: 12),
              _buildInfoRow(
                '희망 금액',
                _budget.isEmpty
                    ? '-'
                    : '$_budget원${_paymentType == PaymentType.hourly ? '/시간' : '/일'}',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[900],
            ),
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
