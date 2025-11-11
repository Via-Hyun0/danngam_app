import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/work.dart';

/// 작업 일지 작성 Bottom Sheet
///
/// Features:
/// - 작업 날짜 선택 (DatePicker)
/// - 작업 시간 입력 (시간/분)
/// - 진행률 슬라이더 (0-100%)
/// - 작업 내용 입력 (TextField)
/// - 작업 완료 체크박스 (자동으로 100% 설정)
class WorkLogFormBottomSheet extends StatefulWidget {
  final Work work;
  final int currentProgress;
  final VoidCallback onSubmit;

  const WorkLogFormBottomSheet({
    super.key,
    required this.work,
    required this.currentProgress,
    required this.onSubmit,
  });

  /// Bottom Sheet 표시 헬퍼 메서드
  static Future<void> show(
    BuildContext context, {
    required Work work,
    required int currentProgress,
    required VoidCallback onSubmit,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WorkLogFormBottomSheet(
        work: work,
        currentProgress: currentProgress,
        onSubmit: onSubmit,
      ),
    );
  }

  @override
  State<WorkLogFormBottomSheet> createState() =>
      _WorkLogFormBottomSheetState();
}

class _WorkLogFormBottomSheetState extends State<WorkLogFormBottomSheet> {
  late DateTime _selectedDate;
  final _hoursController = TextEditingController();
  final _minutesController = TextEditingController();
  late double _progressValue;
  final _contentController = TextEditingController();
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _progressValue = widget.currentProgress.toDouble();
    _hoursController.text = '0';
    _minutesController.text = '0';
  }

  @override
  void dispose() {
    _hoursController.dispose();
    _minutesController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.grey900,
              onPrimary: AppTheme.white,
              surface: AppTheme.white,
              onSurface: AppTheme.grey900,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _handleSubmit() {
    // 유효성 검증
    if (_contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('작업 내용을 입력해주세요'),
          backgroundColor: AppTheme.grey900,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // TODO: 실제로는 WorkLog 생성 및 저장
    // 현재는 SnackBar만 표시
    Navigator.pop(context);
    widget.onSubmit();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('작업 일지가 저장되었습니다'),
        duration: Duration(seconds: 2),
        backgroundColor: AppTheme.grey900,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildWorkSummaryCard(),
                      const SizedBox(height: 24),
                      _buildDatePicker(),
                      const SizedBox(height: 20),
                      _buildWorkTimeInput(),
                      const SizedBox(height: 20),
                      _buildProgressSlider(),
                      const SizedBox(height: 20),
                      _buildContentInput(),
                      const SizedBox(height: 20),
                      _buildCompletionCheckbox(),
                      const SizedBox(height: 24),
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          const Text(
            '작업 일지 작성',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close, color: AppTheme.grey700),
            onPressed: () => Navigator.pop(context),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey400, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: AppTheme.grey700,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    widget.work.location,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
              Text(
                '${widget.currentProgress}%',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const Divider(color: AppTheme.grey300, height: 20),
          Row(
            children: [
              Text(
                '시급 ${widget.work.hourlyRate}만원',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '작업 날짜',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: _selectDate,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.grey300, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppTheme.grey600,
                ),
                const SizedBox(width: 8),
                Text(
                  DateFormat('yyyy-MM-dd').format(_selectedDate),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWorkTimeInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '오늘 작업 시간',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _hoursController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: '시간',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey300,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey300,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey900,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _minutesController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: '분',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey300,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey300,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppTheme.grey900,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          '예: 3시간 20분 작업 시 → 시간: 3, 분: 20 입력',
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.grey600,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '작업 진행률 (%)',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        Slider(
          value: _progressValue,
          min: 0,
          max: 100,
          divisions: 100,
          activeColor: AppTheme.grey900,
          inactiveColor: AppTheme.grey300,
          onChanged: (value) {
            setState(() {
              _progressValue = value;
              if (_isCompleted && value != 100) {
                _isCompleted = false;
              }
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              '0%',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.grey600,
              ),
            ),
            Text(
              '${_progressValue.toInt()}%',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.grey900,
              ),
            ),
            const Text(
              '100%',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.grey600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContentInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '작업 내용',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contentController,
          maxLines: 5,
          decoration: InputDecoration(
            hintText:
                '오늘 수행한 작업 내용을 상세히 기록해주세요.\n예: 2구역 방제 완료, 약제 살포 진행',
            hintStyle: const TextStyle(
              fontSize: 14,
              color: AppTheme.grey500,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey300,
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey300,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grey900,
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionCheckbox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.grey200,
        border: Border.all(color: AppTheme.grey500, width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: _isCompleted,
              onChanged: (value) {
                setState(() {
                  _isCompleted = value ?? false;
                  if (_isCompleted) {
                    _progressValue = 100;
                  }
                });
              },
              activeColor: AppTheme.grey900,
              checkColor: AppTheme.white,
              side: const BorderSide(
                color: AppTheme.grey600,
                width: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '오늘 작업을 완료로 표시',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '체크 시 진행률이 100%로 자동 설정되며, 검수 단계로 전환됩니다.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: AppTheme.grey300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              '취소',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: _handleSubmit,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: AppTheme.grey900,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              '일지 저장하기',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
