import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/features/equipment/views/equipment_registration_complete_screen.dart';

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

  void _onStepContinue() {
    if (_currentStep == 0) {
      if (_selectedType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('장비 종류를 선택해주세요')),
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
      setState(() {
        _currentStep = 2;
      });
    } else if (_currentStep == 2) {
      // 완료
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const EquipmentRegistrationCompleteScreen(),
        ),
      );
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep -= 1;
      });
    } else {
      Navigator.pop(context);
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
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  child: Text(_currentStep == 2 ? '완료' : '다음'),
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
          // Step 0: 장비 종류 선택
          Step(
            title: const Text('장비 종류'),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: EquipmentType.values.map((type) {
                return RadioListTile<EquipmentType>(
                  value: type,
                  groupValue: _selectedType,
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value;
                    });
                  },
                  title: Text(_getEquipmentTypeName(type)),
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),
            ),
          ),

          // Step 1: 장비 정보 입력
          Step(
            title: const Text('장비 정보'),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _manufacturerController,
                  decoration: const InputDecoration(
                    labelText: '제조사',
                    hintText: '제조사를 입력하세요',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _modelController,
                  decoration: const InputDecoration(
                    labelText: '모델명',
                    hintText: '모델명을 입력하세요',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _yearController,
                  decoration: const InputDecoration(
                    labelText: '연식',
                    hintText: '연식을 입력하세요',
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),

          // Step 2: 이미지 추가
          Step(
            title: const Text('이미지 추가'),
            isActive: _currentStep >= 2,
            state: StepState.indexed,
            content: Column(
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
        ],
      ),
    );
  }
}
