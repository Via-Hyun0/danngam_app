import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 작업 신청 화면
/// DEV_REQUIREMENTS.md 기준
class JobApplicationScreen extends StatefulWidget {
  final String jobId;

  const JobApplicationScreen({
    super.key,
    required this.jobId,
  });

  @override
  State<JobApplicationScreen> createState() => _JobApplicationScreenState();
}

class _JobApplicationScreenState extends State<JobApplicationScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<String> _selectedEquipmentIds = [];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  // 현재 사용자가 보유한 장비 목록 (더미)
  List<Equipment> get _userEquipment => DummyData.dummyUserEquipment;

  void _submitApplication() {
    // 유효성 검사
    if (_selectedEquipmentIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('장비를 선택해주세요')),
      );
      return;
    }

    if (_messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('메시지를 입력해주세요')),
      );
      return;
    }

    // Job 정보 가져오기
    final job = DummyData.dummyJobs.firstWhere(
      (j) => j.id == widget.jobId,
      orElse: () => throw Exception('Job not found'),
    );

    final currentUser = DummyData.dummyCurrentUser;

    // 선택한 장비 리스트
    final selectedEquipment = _userEquipment
        .where((eq) => _selectedEquipmentIds.contains(_getEquipmentId(eq)))
        .toList();

    // 1. Application 생성 (더미 데이터에 추가)
    final newApplication = Application(
      id: 'app_${DateTime.now().millisecondsSinceEpoch}',
      jobId: widget.jobId,
      partnerId: currentUser.id,
      partnerName: currentUser.name,
      rating: currentUser.rating,
      completedCount: currentUser.completedCount,
      distance: job.distance,
      equipment: selectedEquipment,
      message: _messageController.text.trim(),
      reviewSnippets: const ['신청자입니다'], // 더미
    );

    // 더미 데이터에 추가
    DummyData.dummyApplications.add(newApplication);

    // 2. ChatRoom 생성 (더미 데이터에 추가)
    final newChatRoom = ChatRoom(
      id: 'chat_${DateTime.now().millisecondsSinceEpoch}',
      jobId: widget.jobId,
      jobTitle: job.title,
      status: 'pending',
      role: 'partner',
      categoryIcon: _getCategoryIcon(job.category),
      location: job.location,
      lastMessage: '신청 완료했습니다',
      lastMessageTime: '방금 전',
      unread: false,
      applicantCount: null,
    );

    DummyData.dummyChatRooms.add(newChatRoom);

    // 3. 첫 메시지 생성
    final newMessage = Message(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      chatRoomId: newChatRoom.id,
      senderId: currentUser.id,
      senderName: currentUser.name,
      content: _messageController.text.trim(),
      timestamp: DateTime.now(),
      isMine: true,
      type: MessageType.text,
    );

    DummyData.dummyMessages.add(newMessage);

    // 4. 채팅방으로 이동
    context.go('/chats/${newChatRoom.id}');

    // 성공 메시지
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('신청이 완료되었습니다')),
    );
  }

  String _getCategoryIcon(String category) {
    // 카테고리별 아이콘 매핑
    switch (category) {
      case '경운·정지':
        return 'agriculture';
      case '파종·이식':
        return 'grass';
      case '방제·시비':
        return 'pest_control';
      case '재배·관리':
        return 'yard';
      case '수확·운반':
        return 'local_shipping';
      case '기타 지원':
        return 'construction';
      default:
        return 'work';
    }
  }

  String _getEquipmentId(Equipment equipment) {
    // Equipment에 id가 없으므로 이름+모델로 임시 ID 생성
    return '${equipment.name}_${equipment.model}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '작업 신청',
          style: TextStyle(
            color: AppTheme.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 장비 선택 섹션
                    Text(
                      '장비 선택',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '신청에 사용할 장비를 선택해주세요 (복수 선택 가능)',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 장비 목록
                    if (_userEquipment.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.grey100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.agriculture, size: 48, color: AppTheme.grey500),
                            const SizedBox(height: 12),
                            Text(
                              '등록된 장비가 없습니다',
                              style: TextStyle(
                                fontSize: 15,
                                color: AppTheme.grey700,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      for (final equipment in _userEquipment)
                        Builder(
                          builder: (context) {
                            final equipmentId = _getEquipmentId(equipment);
                            final isSelected =
                                _selectedEquipmentIds.contains(equipmentId);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: CheckboxListTile(
                                value: isSelected,
                                onChanged: (value) {
                                  setState(() {
                                    if (value == true) {
                                      _selectedEquipmentIds.add(equipmentId);
                                    } else {
                                      _selectedEquipmentIds.remove(equipmentId);
                                    }
                                  });
                                },
                                activeColor: AppTheme.grey900,
                                title: Text(
                                  equipment.name,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.black,
                                  ),
                                ),
                                subtitle: Text(
                                  '${equipment.manufacturer} ${equipment.model} (${equipment.year})',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.grey600,
                                  ),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(
                                    color: isSelected
                                        ? AppTheme.grey900
                                        : AppTheme.grey300,
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                tileColor: isSelected
                                    ? AppTheme.grey100
                                    : AppTheme.white,
                              ),
                            );
                          },
                        ),

                    const SizedBox(height: 32),

                    // 메시지 입력 섹션
                    Text(
                      '메시지',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '농가에게 전달할 메시지를 입력해주세요',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 메시지 입력 필드
                    TextField(
                      controller: _messageController,
                      maxLines: 6,
                      maxLength: 500,
                      decoration: InputDecoration(
                        hintText: '예시: 해당 작업에 경험이 많습니다. 정확하고 빠르게 작업하겠습니다.',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey500,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppTheme.grey300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppTheme.grey300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppTheme.grey900, width: 2),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.black,
                      ),
                    ),

                    const SizedBox(height: 80), // Bottom button 공간
                  ],
                ),
              ),
            ),
          ),

          // 하단 신청 버튼
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border(
                top: BorderSide(color: AppTheme.grey300, width: 1),
              ),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submitApplication,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grey900,
                    foregroundColor: AppTheme.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '신청하기',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
