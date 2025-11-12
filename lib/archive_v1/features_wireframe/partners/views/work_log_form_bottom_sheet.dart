import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/work.dart';
import '../../../shared/models/work_log.dart';
import '../../../core/utils/dummy_data.dart';

/// 작업 일지 작성 Bottom Sheet
///
/// Features:
/// - 작업 날짜 선택 (DatePicker)
/// - 작업 시간 선택 (TimePicker - 시작/종료)
/// - 진행률 슬라이더 (0-100%)
/// - 작업 내용 입력 (TextField, 최대 500자)
/// - 사진 첨부 버튼 (구현 예정)
class WorkLogFormBottomSheet extends StatefulWidget {
  final Work work;
  final VoidCallback? onSubmit;

  const WorkLogFormBottomSheet({
    super.key,
    required this.work,
    this.onSubmit,
  });

  /// Bottom Sheet 표시 헬퍼 메서드
  static Future<void> show(
    BuildContext context, {
    required Work work,
    VoidCallback? onSubmit,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WorkLogFormBottomSheet(
        work: work,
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
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late double _progressValue;
  final _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _progressValue = widget.work.progress.toDouble();

    // 기본값: 시작 시간은 4시간 전, 종료 시간은 현재
    final now = DateTime.now();
    final startDateTime = now.subtract(const Duration(hours: 4));
    _startTime = TimeOfDay(hour: startDateTime.hour, minute: startDateTime.minute);
    _endTime = TimeOfDay(hour: now.hour, minute: now.minute);
  }

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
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

  Future<void> _selectStartTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _startTime,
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
    if (picked != null && picked != _startTime) {
      setState(() {
        _startTime = picked;
      });
    }
  }

  Future<void> _selectEndTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _endTime,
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
    if (picked != null && picked != _endTime) {
      setState(() {
        _endTime = picked;
      });
    }
  }

  double _calculateTotalHours() {
    final startMinutes = _startTime.hour * 60 + _startTime.minute;
    final endMinutes = _endTime.hour * 60 + _endTime.minute;
    final diff = endMinutes - startMinutes;
    return diff > 0 ? diff / 60 : 0;
  }

  void _showPhotoInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('사진 첨부 기능은 구현 예정입니다'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleSubmit() {
    // WorkLog 객체 생성
    final totalHours = _calculateTotalHours();
    final startDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _startTime.hour,
      _startTime.minute,
    );
    final endDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _endTime.hour,
      _endTime.minute,
    );

    final newLog = WorkLog(
      id: 'log_${DateTime.now().millisecondsSinceEpoch}',
      workId: widget.work.id,
      date:
          '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}',
      hours: totalHours,
      progressBefore: widget.work.progress,
      progressAfter: _progressValue.toInt(),
      content: _contentController.text.trim().isEmpty
          ? '작업 내용 미입력'
          : _contentController.text.trim(),
      photos: const [],
      isCompleted: false,
      createdAt: DateTime.now(),
      startTime: startDateTime,
      endTime: endDateTime,
    );

    // 더미 데이터에 추가 (와이어프레임 단계)
    DummyData.dummyWorkLogs.add(newLog);

    // Bottom Sheet 닫기
    Navigator.pop(context);

    // 성공 메시지
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('일지가 저장되었습니다'),
        duration: Duration(seconds: 2),
        backgroundColor: AppTheme.grey900,
      ),
    );

    // 콜백 실행
    if (widget.onSubmit != null) {
      widget.onSubmit!();
    }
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
                      _buildDatePicker(),
                      const SizedBox(height: 20),
                      _buildWorkTimeInput(),
                      const SizedBox(height: 20),
                      _buildProgressSlider(),
                      const SizedBox(height: 20),
                      _buildContentInput(),
                      const SizedBox(height: 20),
                      _buildPhotoAttachment(),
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
    final totalHours = _calculateTotalHours();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '작업 시간',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            // 시작 시간
            Expanded(
              child: InkWell(
                onTap: _selectStartTime,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.grey100,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.grey300, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '시작 시간',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 18,
                            color: AppTheme.grey700,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${_startTime.hour.toString().padLeft(2, '0')}:${_startTime.minute.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // 종료 시간
            Expanded(
              child: InkWell(
                onTap: _selectEndTime,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.grey100,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.grey300, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '종료 시간',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 18,
                            color: AppTheme.grey700,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${_endTime.hour.toString().padLeft(2, '0')}:${_endTime.minute.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // 총 시간 표시
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppTheme.grey300, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '총 작업 시간',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey700,
                ),
              ),
              Text(
                '${totalHours.toStringAsFixed(1)}시간',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
            ],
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
          maxLength: 500,
          decoration: InputDecoration(
            hintText: '오늘 수행한 작업 내용을 작성해주세요',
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
            counterStyle: const TextStyle(
              fontSize: 12,
              color: AppTheme.grey500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoAttachment() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '사진 첨부 (선택)',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _showPhotoInfo,
          icon: const Icon(Icons.photo_camera, size: 20),
          label: const Text('사진 추가'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.grey700,
            side: const BorderSide(color: AppTheme.grey300, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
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
              '저장하기',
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
