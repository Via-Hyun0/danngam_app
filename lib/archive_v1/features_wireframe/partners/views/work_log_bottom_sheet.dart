import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/work_log.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';

class WorkLogBottomSheet extends StatefulWidget {
  final String workId;
  final String workTitle;
  final String location;
  final int currentProgress;

  const WorkLogBottomSheet({
    super.key,
    required this.workId,
    required this.workTitle,
    required this.location,
    required this.currentProgress,
  });

  @override
  State<WorkLogBottomSheet> createState() => _WorkLogBottomSheetState();
}

class _WorkLogBottomSheetState extends State<WorkLogBottomSheet> {
  DateTime selectedDate = DateTime.now();
  late DateTime startTime;
  late DateTime endTime;
  int hours = 0;
  int minutes = 0;
  late double progress;
  final TextEditingController contentController = TextEditingController();
  bool isCompleted = false;
  final List<String?> photos = [null, null, null];

  @override
  void initState() {
    super.initState();
    progress = widget.currentProgress.toDouble();
    // 더미 시간 설정 (현재 시간 기준)
    startTime = DateTime.now().subtract(const Duration(hours: 4));
    endTime = DateTime.now();
    hours = 4;
  }

  @override
  void dispose() {
    contentController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _showVoiceInputInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('음성 입력 기능은 추후 지원 예정입니다'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showPhotoInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('사진 첨부 기능은 추후 지원 예정입니다'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // 헤더
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppTheme.grey200)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '작업 일지 기록',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: AppTheme.grey900),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // 내용
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    // 작업 요약
                    const Text(
                      '작업 요약',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.grey100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          _buildSummaryRow('작업', widget.workTitle),
                          _buildSummaryRow('위치', widget.location),
                          _buildSummaryRow('현재 진행률', '${widget.currentProgress}%'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 날짜 선택
                    const Text(
                      '작업 날짜',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.grey100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.grey400),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 20,
                              color: AppTheme.grey700,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '${selectedDate.year}.${selectedDate.month.toString().padLeft(2, '0')}.${selectedDate.day.toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppTheme.grey900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 작업 시간
                    const Text(
                      '작업 시간',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTimeInput(
                            label: '시간',
                            value: hours,
                            onChanged: (value) => setState(() => hours = value),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildTimeInput(
                            label: '분',
                            value: minutes,
                            onChanged: (value) => setState(() => minutes = value),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 진행률
                    const Text(
                      '진행률',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: progress,
                            min: 0,
                            max: 100,
                            divisions: 20,
                            label: '${progress.toInt()}%',
                            activeColor: AppTheme.grey900,
                            inactiveColor: AppTheme.grey300,
                            onChanged: isCompleted
                                ? null
                                : (value) => setState(() => progress = value),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.grey100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${progress.toInt()}%',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 작업 내용
                    const Text(
                      '작업 내용',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: contentController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: '오늘 수행한 작업 내용을 상세히 기록해주세요',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey500,
                        ),
                        filled: true,
                        fillColor: AppTheme.grey100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppTheme.grey400),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppTheme.grey400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.grey900,
                            width: 2,
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _showVoiceInputInfo,
                        icon: const Icon(Icons.mic, size: 18),
                        label: const Text('음성 입력'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppTheme.grey700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 현장 사진
                    const Text(
                      '현장 사진 (최대 3장)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildPhotoPlaceholder(0),
                        const SizedBox(width: 12),
                        _buildPhotoPlaceholder(1),
                        const SizedBox(width: 12),
                        _buildPhotoPlaceholder(2),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 완료 체크
                    CheckboxListTile(
                      title: const Text(
                        '오늘 작업을 완료로 표시',
                        style: TextStyle(fontSize: 14, color: AppTheme.grey900),
                      ),
                      value: isCompleted,
                      onChanged: (value) {
                        setState(() {
                          isCompleted = value!;
                          if (isCompleted) {
                            progress = 100;
                          }
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: AppTheme.grey900,
                      checkColor: AppTheme.white,
                    ),

                    const SizedBox(height: 20),

                    // 저장 버튼
                    ElevatedButton(
                      onPressed: () {
                        // WorkLog 생성
                        final newLog = WorkLog(
                          id: 'log_${DateTime.now().millisecondsSinceEpoch}',
                          workId: widget.workId,
                          date:
                              '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                          hours: hours + (minutes / 60),
                          progressBefore: widget.currentProgress,
                          progressAfter: progress.toInt(),
                          content: contentController.text.isNotEmpty
                              ? contentController.text
                              : '작업 내용 미입력',
                          photos: const [],
                          isCompleted: isCompleted,
                          createdAt: DateTime.now(),
                          startTime: startTime,
                          endTime: endTime,
                        );

                        // 더미 데이터에 추가 (와이어프레임 단계)
                        DummyData.dummyWorkLogs.add(newLog);

                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('작업 일지가 등록되었습니다')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.grey900,
                        foregroundColor: AppTheme.white,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      child: const Text('제출하기'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppTheme.grey700),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeInput({
    required String label,
    required int value,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.grey400),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: AppTheme.grey700),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove, size: 20),
                color: AppTheme.grey700,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: value > 0 ? () => onChanged(value - 1) : null,
              ),
              const SizedBox(width: 12),
              Text(
                value.toString().padLeft(2, '0'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                icon: const Icon(Icons.add, size: 20),
                color: AppTheme.grey700,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () => onChanged(value + 1),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoPlaceholder(int index) {
    return Expanded(
      child: GestureDetector(
        onTap: _showPhotoInfo,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.grey400),
          ),
          child: photos[index] == null
              ? const Center(
                  child: Icon(
                    Icons.camera_alt,
                    size: 32,
                    color: AppTheme.grey500,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
