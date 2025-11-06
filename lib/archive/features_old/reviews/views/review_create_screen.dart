import 'package:flutter/material.dart';

class ReviewCreateScreen extends StatefulWidget {
  final String workId;
  final String revieweeId;

  const ReviewCreateScreen({
    super.key,
    required this.workId,
    required this.revieweeId,
  });

  @override
  State<ReviewCreateScreen> createState() => _ReviewCreateScreenState();
}

class _ReviewCreateScreenState extends State<ReviewCreateScreen> {
  int _rating = 0;
  final List<String> _selectedTags = [];
  final _messageController = TextEditingController();

  final List<String> _availableTags = [
    '친절해요',
    '꼼꼼해요',
    '시간약속 잘 지켜요',
    '전문적이에요',
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('별점을 선택해주세요')),
      );
      return;
    }

    if (_messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('한줄평을 입력해주세요')),
      );
      return;
    }

    // TODO: Firebase 연결 후 리뷰 저장
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('후기 등록 완료 (Firebase 미연결)')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('후기 작성'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Star Rating
              Text(
                '별점',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final starNumber = index + 1;
                  return IconButton(
                    icon: Icon(
                      starNumber <= _rating ? Icons.star : Icons.star_border,
                      size: 48,
                    ),
                    color: Colors.grey[900],
                    onPressed: () {
                      setState(() {
                        _rating = starNumber;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 32),

              // Review Tags
              Text(
                '태그 선택',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableTags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return FilterChip(
                    label: Text(tag),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTags.add(tag);
                        } else {
                          _selectedTags.remove(tag);
                        }
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: Colors.grey[300],
                    checkmarkColor: Colors.grey[900],
                    labelStyle: TextStyle(
                      fontSize: 14,
                      color: isSelected ? Colors.grey[900] : Colors.grey[700],
                    ),
                    side: BorderSide(
                      color: isSelected ? Colors.grey[900]! : Colors.grey[400]!,
                      width: isSelected ? 2 : 1,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),

              // One-line Message
              Text(
                '한줄평',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _messageController,
                maxLength: 100,
                decoration: InputDecoration(
                  hintText: '작업에 대한 후기를 남겨주세요',
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: _submitReview,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              backgroundColor: Colors.grey[900],
              foregroundColor: Colors.white,
            ),
            child: const Text('후기 등록'),
          ),
        ),
      ),
    );
  }
}
