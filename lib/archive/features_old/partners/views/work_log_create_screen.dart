import 'package:flutter/material.dart';

class WorkLogCreateScreen extends StatefulWidget {
  const WorkLogCreateScreen({super.key});

  @override
  State<WorkLogCreateScreen> createState() => _WorkLogCreateScreenState();
}

class _WorkLogCreateScreenState extends State<WorkLogCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _contentController = TextEditingController();
  double _progressRate = 0.0;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('일지 작성 완료 (Firebase 미연결)'),
          duration: Duration(seconds: 2),
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 일지 작성'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Progress rate slider
                    Text(
                      '진행률',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _progressRate,
                            min: 0,
                            max: 100,
                            divisions: 20,
                            activeColor: Colors.grey[900],
                            inactiveColor: Colors.grey[300],
                            onChanged: (value) {
                              setState(() {
                                _progressRate = value;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '${_progressRate.toInt()}%',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[900],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Content field
                    Text(
                      '작업 내용',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _contentController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: '오늘 진행한 작업 내용을 작성해주세요',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return '작업 내용을 입력해주세요';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Image upload placeholder
                    Text(
                      '사진 첨부',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('사진 첨부 기능은 아직 구현되지 않았습니다'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_photo_alternate),
                      label: const Text('사진 첨부 (미구현)'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey[300]!),
                ),
              ),
              child: ElevatedButton(
                onPressed: _handleSubmit,
                child: const Text('작성 완료'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
