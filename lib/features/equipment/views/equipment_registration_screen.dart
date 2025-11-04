import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/core/constants/equipment_types.dart';
import 'package:danngam_app/features/equipment/views/dialogs/equipment_confirm_dialog.dart';
import 'package:go_router/go_router.dart';

class EquipmentRegistrationScreen extends StatefulWidget {
  const EquipmentRegistrationScreen({super.key});

  @override
  State<EquipmentRegistrationScreen> createState() =>
      _EquipmentRegistrationScreenState();
}

class _EquipmentRegistrationScreenState
    extends State<EquipmentRegistrationScreen> {
  int _currentStep = 0;
  EquipmentType? _selectedType;
  String? _selectedDetailedTypeId; // 기타 선택 시 세부 장비 ID
  final TextEditingController _manufacturerController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  @override
  void dispose() {
    _manufacturerController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  String _getEquipmentTypeName(EquipmentType type) {
    if (type == EquipmentType.etc && _selectedDetailedTypeId != null) {
      final detailedType = DetailedEquipmentTypes.findById(_selectedDetailedTypeId!);
      if (detailedType != null) {
        return '기타 (${detailedType.name})';
      }
    }

    switch (type) {
      case EquipmentType.tractor:
        return '트랙터';
      case EquipmentType.transplanter:
        return '이앙기';
      case EquipmentType.drone:
        return '드론';
      case EquipmentType.combine:
        return '콤바인';
      case EquipmentType.etc:
        return '기타';
    }
  }

  void _showImageSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('이미지 추가는 추후 구현 예정입니다')),
    );
  }

  /// 세부 농기계 선택 Bottom Sheet
  void _showDetailedEquipmentPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '세부 장비 선택',
                    style: TextStyle(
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
              const SizedBox(height: 8),
              const Text(
                '정확한 장비 종류를 선택해주세요',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: DetailedEquipmentCategory.values.map((category) {
                    final equipmentList =
                        DetailedEquipmentTypes.getByCategory(category);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            category.displayName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ...equipmentList.map((equipment) {
                          return RadioListTile<String>(
                            value: equipment.id,
                            groupValue: _selectedDetailedTypeId,
                            onChanged: (value) {
                              setState(() {
                                _selectedDetailedTypeId = value;
                              });
                              Navigator.pop(context);
                            },
                            title: Text(equipment.name),
                            contentPadding: EdgeInsets.zero,
                          );
                        }),
                        const Divider(),
                      ],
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

  void _onStepContinue() {
    if (_currentStep == 0) {
      if (_selectedType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('장비 종류를 선택해주세요')),
        );
        return;
      }

      // 기타 선택 시 세부 장비 선택 확인
      if (_selectedType == EquipmentType.etc && _selectedDetailedTypeId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('세부 장비를 선택해주세요')),
        );
        return;
      }

      setState(() {
        _currentStep = 1;
      });
    } else if (_currentStep == 1) {
      if (_manufacturerController.text.isEmpty ||
          _modelController.text.isEmpty ||
          _yearController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('모든 정보를 입력해주세요')),
        );
        return;
      }

      // 연식 유효성 검사
      final year = int.tryParse(_yearController.text);
      final currentYear = DateTime.now().year;
      if (year == null || year < 1950 || year > currentYear) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('올바른 연식을 입력해주세요 (1950~$currentYear)')),
        );
        return;
      }

      setState(() {
        _currentStep = 2;
      });
    } else if (_currentStep == 2) {
      // 완료 - 확인 다이얼로그 표시
      _showConfirmDialog();
    }
  }

  /// 등록 정보 확인 다이얼로그
  void _showConfirmDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => EquipmentConfirmDialog(
        equipmentType: _selectedType,
        detailedTypeId: _selectedDetailedTypeId,
        manufacturer: _manufacturerController.text,
        model: _modelController.text,
        year: _yearController.text,
      ),
    );

    if (confirmed == true && mounted) {
      context.go('/equipment-registration-complete');
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep -= 1;
      });
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('농기계 등록'),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: _onStepContinue,
        onStepCancel: _onStepCancel,
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: details.onStepContinue,
                    child: Text(_currentStep == 2 ? '완료' : '다음'),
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
          // Step 0: 장비 종류 선택
          Step(
            title: const Text('장비 종류'),
            isActive: _currentStep == 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
            content: Container(
              constraints: const BoxConstraints(minHeight: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: EquipmentType.values.map((type) {
                  return RadioListTile<EquipmentType>(
                    value: type,
                    groupValue: _selectedType,
                    onChanged: (value) {
                      setState(() {
                        _selectedType = value;
                        // 기타 선택 시 세부 장비 선택 초기화 및 Bottom Sheet 표시
                        if (value == EquipmentType.etc) {
                          _selectedDetailedTypeId = null;
                          // Bottom Sheet 표시
                          Future.microtask(() => _showDetailedEquipmentPicker());
                        } else {
                          _selectedDetailedTypeId = null;
                        }
                      });
                    },
                    title: Text(_getEquipmentTypeName(type)),
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList(),
              ),
            ),
          ),

          // Step 1: 장비 정보 입력
          Step(
            title: const Text('장비 정보'),
            isActive: _currentStep == 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
            content: Container(
              constraints: const BoxConstraints(minHeight: 50),
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _manufacturerController,
                    decoration: const InputDecoration(
                      labelText: '제조사',
                      hintText: '제조사를 입력하세요',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _modelController,
                    decoration: const InputDecoration(
                      labelText: '모델명',
                      hintText: '모델명을 입력하세요',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _yearController,
                    decoration: const InputDecoration(
                      labelText: '연식',
                      hintText: '예: 2020',
                      border: OutlineInputBorder(),
                      helperText: '장비 제조 연도를 입력하세요',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Step 2: 이미지 추가
          Step(
            title: const Text('이미지 추가'),
            isActive: _currentStep == 2,
            state: StepState.indexed,
            content: Container(
              constraints: const BoxConstraints(minHeight: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: _showImageSnackBar,
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey[400]!,
                          width: 2,
                          strokeAlign: BorderSide.strokeAlignInside,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate,
                            size: 48,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '터치하여 이미지 추가',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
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
}
