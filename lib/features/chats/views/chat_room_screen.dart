import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/features/chats/components/message_bubble_widget.dart';
import 'package:danngam_app/features/chats/components/application_card_widget.dart';
import 'package:danngam_app/features/chats/views/dialogs/reject_application_dialog.dart';

/// 채팅방 화면
/// DEV_REQUIREMENTS.md 섹션 4.4 기준
/// - 헤더 (작업명, 상태, 신청자 수)
/// - 신청 카드 (pending 상태일 때만)
/// - 메시지 영역
/// - 빠른 답장 (조건부)
/// - 입력 영역
class ChatRoomScreen extends StatefulWidget {
  final String roomId;

  const ChatRoomScreen({
    super.key,
    required this.roomId,
  });

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final TextEditingController _messageController = TextEditingController();
  late ChatRoom _chatRoom;
  late List<Message> _messages;
  late List<Application> _applications;

  // 빠른 답장 목록 (조건부)
  final List<String> _quickReplies = [
    '확인했습니다',
    '감사합니다',
    '네, 가능합니다',
    '조금만 기다려주세요',
  ];

  @override
  void initState() {
    super.initState();
    _loadChatRoomData();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  /// 채팅방 데이터 로드
  void _loadChatRoomData() {
    // 채팅방 정보
    _chatRoom = DummyData.dummyChatRooms.firstWhere(
      (room) => room.id == widget.roomId,
      orElse: () => DummyData.dummyChatRooms.first,
    );

    // 메시지 목록
    _messages = DummyData.getMessagesForChatRoom(widget.roomId);

    // 신청 목록 (pending 상태일 때만)
    if (_chatRoom.status == 'pending' && _chatRoom.role == 'farm') {
      _applications = DummyData.getApplicationsForJob(_chatRoom.jobId);
    } else {
      _applications = [];
    }
  }

  /// 상태 라벨
  String _getStatusLabel() {
    switch (_chatRoom.status) {
      case 'pending':
        return '대기';
      case 'in-progress':
        return '진행중';
      case 'completed':
        return '완료';
      case 'canceled':
        return '취소';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _chatRoom.jobTitle,
              style: const TextStyle(fontSize: 16),
            ),
            Row(
              children: [
                Text(
                  _getStatusLabel(),
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
                if (_chatRoom.applicantCount != null &&
                    _chatRoom.applicantCount! > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.grey900,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '신청 ${_chatRoom.applicantCount}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('작업 상세 정보 (구현 예정)'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 신청 카드 (pending 상태, 농가일 때만)
          if (_applications.isNotEmpty) _buildApplicationSection(),

          // 메시지 영역
          Expanded(
            child: _buildMessageList(),
          ),

          // 빠른 답장 (조건부)
          if (_shouldShowQuickReplies()) _buildQuickReplies(),

          // 입력 영역
          _buildInputArea(),
        ],
      ),
    );
  }

  /// 신청 섹션
  Widget _buildApplicationSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.notifications, size: 20, color: AppTheme.grey700),
              const SizedBox(width: 8),
              Text(
                '신청 검토',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 신청 카드 목록
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _applications.length,
              itemBuilder: (context, index) {
                final application = _applications[index];
                return SizedBox(
                  width: MediaQuery.of(context).size.width * 0.85,
                  child: ApplicationCardWidget(
                    application: application,
                    onReject: () => _handleReject(application),
                    onAccept: () => _handleAccept(application),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 메시지 리스트
  Widget _buildMessageList() {
    if (_messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: AppTheme.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '메시지가 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.grey600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return MessageBubbleWidget(message: message);
      },
    );
  }

  /// 빠른 답장 표시 조건
  bool _shouldShowQuickReplies() {
    // 예시: 진행중 상태일 때만 표시
    return _chatRoom.status == 'in-progress';
  }

  /// 빠른 답장
  Widget _buildQuickReplies() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _quickReplies.map((reply) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: OutlinedButton(
                onPressed: () => _sendQuickReply(reply),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  side: BorderSide(color: AppTheme.grey400),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  reply,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey800,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// 입력 영역
  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          // 메시지 입력 필드
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: '메시지를 입력하세요',
                hintStyle: TextStyle(color: AppTheme.grey500),
                filled: true,
                fillColor: AppTheme.grey100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              maxLines: 1,
            ),
          ),
          const SizedBox(width: 8),

          // 전송 버튼
          IconButton(
            onPressed: _sendMessage,
            icon: Icon(
              Icons.send,
              color: AppTheme.grey900,
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.grey200,
              padding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  /// 메시지 전송
  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    // Temporary: Show SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('메시지 전송: "$message" (구현 예정)'),
        duration: const Duration(seconds: 2),
      ),
    );

    _messageController.clear();
  }

  /// 빠른 답장 전송
  void _sendQuickReply(String reply) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('빠른 답장 전송: "$reply" (구현 예정)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// 신청 거절
  void _handleReject(Application application) {
    // 거절 확인 다이얼로그 표시
    RejectApplicationDialog.show(
      context,
      partnerName: application.partnerName,
      onConfirm: () {
        // 실제로 거절 처리 (Wireframe: 더미)
        setState(() {
          // TODO: Application 상태 변경 (Riverpod 도입 시 구현)
        });

        // 피드백
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${application.partnerName} 님의 신청을 거절했습니다'),
            duration: const Duration(seconds: 2),
            backgroundColor: AppTheme.grey800,
          ),
        );
      },
    );
  }

  /// 신청 수락
  void _handleAccept(Application application) {
    // 수락 처리 (Wireframe: 더미)
    setState(() {
      // TODO: Application 상태 변경 (Riverpod 도입 시 구현)
      // - Application status: pending → accepted
      // - ChatRoom status: pending → in-progress
    });

    // 명확한 피드백
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.white, size: 20),
            const SizedBox(width: 8),
            Text('${application.partnerName} 님을 선택했습니다'),
          ],
        ),
        duration: const Duration(seconds: 3),
        backgroundColor: AppTheme.grey900,
      ),
    );
  }
}
