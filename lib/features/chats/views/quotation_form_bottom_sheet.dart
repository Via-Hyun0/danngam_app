import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:danngam_app/shared/models/quotation.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';

class QuotationFormBottomSheet extends StatefulWidget {
  final String chatRoomId;
  final String jobId;
  final String providerId;

  const QuotationFormBottomSheet({
    super.key,
    required this.chatRoomId,
    required this.jobId,
    required this.providerId,
  });

  @override
  State<QuotationFormBottomSheet> createState() => _QuotationFormBottomSheetState();
}

class _QuotationFormBottomSheetState extends State<QuotationFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _workPlanController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  final List<String> _selectedEquipmentIds = [];

  late List<Equipment> _availableEquipment;

  @override
  void initState() {
    super.initState();
    _availableEquipment = DummyData.getEquipmentByOwnerId(widget.providerId);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _workPlanController.dispose();
    super.dispose();
  }

  Future<void> _selectStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        // Reset end date if it's before start date
        if (_endDate != null && _endDate!.isBefore(_startDate!)) {
          _endDate = null;
        }
      });
    }
  }

  Future<void> _selectEndDate() async {
    if (_startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('시작 날짜를 먼저 선택해주세요')),
      );
      return;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate!,
      firstDate: _startDate!,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
      });
    }
  }

  void _submitQuotation() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('작업 가능 기간을 선택해주세요')),
      );
      return;
    }

    final amount = int.tryParse(_amountController.text.replaceAll(',', ''));
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('올바른 금액을 입력해주세요')),
      );
      return;
    }

    final quotation = Quotation(
      quotationId: 'quote${DateTime.now().millisecondsSinceEpoch}',
      chatRoomId: widget.chatRoomId,
      jobId: widget.jobId,
      providerId: widget.providerId,
      proposedAmount: amount,
      availableDates: QuotationDates(
        startDate: _startDate!,
        endDate: _endDate!,
      ),
      workPlan: _workPlanController.text.trim(),
      equipmentIds: _selectedEquipmentIds,
      createdAt: DateTime.now(),
    );

    Navigator.pop(context, quotation);
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy년 M월 d일');

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '견적서 작성',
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
                const SizedBox(height: 24),

                // 1. Proposed Amount
                Text(
                  '제안 금액',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[900],
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    TextInputFormatter.withFunction((oldValue, newValue) {
                      if (newValue.text.isEmpty) return newValue;
                      final number = int.parse(newValue.text);
                      final formatted = NumberFormat('#,###').format(number);
                      return TextEditingValue(
                        text: formatted,
                        selection: TextSelection.collapsed(offset: formatted.length),
                      );
                    }),
                  ],
                  decoration: InputDecoration(
                    hintText: '금액 입력',
                    suffixText: '원',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '금액을 입력해주세요';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // 2. Available Dates
                Text(
                  '작업 가능 기간',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[900],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectStartDate,
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          _startDate == null ? '시작 날짜' : dateFormat.format(_startDate!),
                          style: TextStyle(
                            fontSize: 13,
                            color: _startDate == null ? Colors.grey[600] : Colors.black,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: Colors.grey[400]!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text('~'),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _selectEndDate,
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(
                          _endDate == null ? '종료 날짜' : dateFormat.format(_endDate!),
                          style: TextStyle(
                            fontSize: 13,
                            color: _endDate == null ? Colors.grey[600] : Colors.black,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: Colors.grey[400]!),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // 3. Work Plan
                Text(
                  '작업 계획',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[900],
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _workPlanController,
                  maxLines: 5,
                  maxLength: 500,
                  decoration: InputDecoration(
                    hintText: '작업 계획을 상세히 입력해주세요',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return '작업 계획을 입력해주세요';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // 4. Equipment Selection (Optional)
                if (_availableEquipment.isNotEmpty) ...[
                  Text(
                    '사용 장비 (선택)',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._availableEquipment.map((equipment) {
                    final isSelected = _selectedEquipmentIds.contains(equipment.equipmentId);
                    return CheckboxListTile(
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _selectedEquipmentIds.add(equipment.equipmentId);
                          } else {
                            _selectedEquipmentIds.remove(equipment.equipmentId);
                          }
                        });
                      },
                      title: Text(
                        '${equipment.type.displayName} - ${equipment.manufacturer} ${equipment.model}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  }),
                  const SizedBox(height: 20),
                ],

                // 5. Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 56),
                          side: BorderSide(color: Colors.grey[400]!),
                        ),
                        child: const Text('취소'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitQuotation,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(0, 56),
                          backgroundColor: Colors.grey[900],
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('전송'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
