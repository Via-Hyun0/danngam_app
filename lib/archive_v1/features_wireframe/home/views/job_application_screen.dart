import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 작업 신청 화면
/// HTML 디자인 기준으로 재구성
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

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  // 현재 사용자의 주 장비 (첫 번째 장비)
  Equipment? get _primaryEquipment {
    final userEquipment = DummyData.dummyUserEquipment;
    return userEquipment.isNotEmpty ? userEquipment.first : null;
  }

  void _submitApplication() {
    // Job 정보 가져오기
    final job = DummyData.dummyJobs.firstWhere(
      (j) => j.id == widget.jobId,
      orElse: () => throw Exception('Job not found'),
    );

    final currentUser = DummyData.dummyCurrentUser;
    final primaryEquipment = _primaryEquipment;

    // 장비 체크
    if (primaryEquipment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('등록된 장비가 없습니다. 장비를 먼저 등록해주세요.')),
      );
      return;
    }

    // 메시지는 선택사항이므로 빈 값도 허용

    // 1. Application 생성 (더미 데이터에 추가)
    final newApplication = Application(
      id: 'app_${DateTime.now().millisecondsSinceEpoch}',
      jobId: widget.jobId,
      partnerId: currentUser.id,
      partnerName: currentUser.name,
      rating: currentUser.rating,
      completedCount: currentUser.completedCount,
      distance: job.distance,
      equipment: [primaryEquipment],
      message: _messageController.text.trim().isEmpty
          ? '신청합니다'
          : _messageController.text.trim(),
      reviewSnippets: const ['신청자입니다'], // 더미
      status: 'pending', // 초기 상태: 대기중
      createdAt: DateTime.now(),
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
      content: newApplication.message,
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

  @override
  Widget build(BuildContext context) {
    // jobId로 작업 찾기
    final job = DummyData.dummyJobs.firstWhere(
      (j) => j.id == widget.jobId,
      orElse: () => throw Exception('Job not found'),
    );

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
                    // 작업 정보 요약
                    _buildJobSummarySection(job),
                    const SizedBox(height: 24),

                    // 메시지 작성 (선택)
                    _buildMessageSection(),
                    const SizedBox(height: 24),

                    // 내 장비 정보
                    _buildEquipmentSection(),
                    const SizedBox(height: 24),

                    // 신청 후 안내
                    _buildApplicationGuideSection(),
                    const SizedBox(height: 80), // Bottom button 공간
                  ],
                ),
              ),
            ),
          ),

          // 하단 신청 버튼
          _buildBottomButton(context),
        ],
      ),
    );
  }

  /// 작업 정보 요약 섹션
  Widget _buildJobSummarySection(Job job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '작업 정보 요약',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 정보 카드
        Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            border: Border.all(color: AppTheme.grey300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              _buildSummaryRow(label: '작업명', value: job.title),
              _buildSummaryRow(label: '작업 위치', value: job.location),
              _buildSummaryRow(label: '작업 기간', value: '2025.${job.date}'),
              _buildSummaryRow(label: '단가', value: job.price),
              _buildSummaryRow(label: '작업 규모', value: '${job.area}ha'),
              _buildSummaryRow(label: '예상 소요', value: job.time),
              _buildSummaryRow(
                label: '거리',
                value: '약 ${job.distance}km',
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 요약 정보 행
  Widget _buildSummaryRow({
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: isLast
              ? BorderSide.none
              : BorderSide(color: AppTheme.grey200, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey700,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 메시지 작성 섹션 (선택)
  Widget _buildMessageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Row(
          children: [
            Text(
              '메시지',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.grey200,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '선택',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.grey700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // 메시지 입력 필드
        TextField(
          controller: _messageController,
          maxLength: 30,
          decoration: InputDecoration(
            hintText: '예: 트랙터 보유, 오전 시간대 작업 가능',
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
      ],
    );
  }

  /// 내 장비 정보 섹션
  Widget _buildEquipmentSection() {
    final equipment = _primaryEquipment;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '내 장비 정보',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 장비 카드
        if (equipment == null)
          // 등록된 장비가 없을 때
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              border: Border.all(color: AppTheme.grey300),
              borderRadius: BorderRadius.circular(12),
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
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    context.pushNamed('equipment-management');
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppTheme.grey900),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '장비 등록하기',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          // 등록된 장비가 있을 때
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border.all(color: AppTheme.grey300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 장비 정보
                Row(
                  children: [
                    // 장비 아이콘
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.grey200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _getEquipmentIcon(equipment.name),
                        size: 24,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // 장비 정보 텍스트
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            equipment.name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${equipment.manufacturer} ${equipment.model}',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.grey600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Divider
                const SizedBox(height: 12),
                Divider(
                  color: AppTheme.grey200,
                  thickness: 1,
                  height: 1,
                ),
                const SizedBox(height: 12),

                // 장비 정보 수정하기 버튼
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      context.pushNamed('equipment-management');
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppTheme.grey400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      '장비 정보 수정하기',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  /// 신청 후 안내 섹션
  Widget _buildApplicationGuideSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '신청 후 안내',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 안내 박스
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGuideRow('신청 후 자동으로 채팅방이 생성됩니다'),
              const SizedBox(height: 8),
              _buildGuideRow('농가가 확인 후 견적서를 보낼 수 있습니다'),
              const SizedBox(height: 8),
              _buildGuideRow('견적서 수락 시 작업이 확정됩니다'),
            ],
          ),
        ),
      ],
    );
  }

  /// 안내 행
  Widget _buildGuideRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: AppTheme.grey600,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey800,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  /// 하단 버튼
  Widget _buildBottomButton(BuildContext context) {
    return Container(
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
    );
  }

  /// 장비명에 따른 Material Icons 반환
  IconData _getEquipmentIcon(String equipment) {
    switch (equipment) {
      case '트랙터':
        return Icons.local_shipping;
      case '콤바인':
        return Icons.agriculture;
      case '이앙기':
        return Icons.eco;
      case '파종기':
        return Icons.grass;
      case '드론':
        return Icons.flight;
      case '분무기':
        return Icons.opacity;
      case '제초기':
        return Icons.cleaning_services;
      case '전지가위':
        return Icons.content_cut;
      case '수확기':
        return Icons.shopping_basket;
      case '공구세트':
        return Icons.build;
      case '설치도구':
        return Icons.handyman;
      default:
        return Icons.build;
    }
  }
}
