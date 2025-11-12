import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/features/chats/components/message_bubble_widget.dart';
import 'package:danngam_app/features/chats/components/application_list_widget.dart';
import 'package:danngam_app/features/chats/views/dialogs/reject_application_dialog.dart';
import 'package:danngam_app/features/chats/views/dialogs/accept_application_dialog.dart';

/// 채팅방 화면
/// DEV_REQUIREMENTS.md 섹션 4.4 기준
/// - 헤더 (작업명, 상태, 신청자 수)
/// - 신청 카드 (pending 상태일 때만)
/// - 메시지 영역 (자동 스크롤)
/// - 빠른 답장 (조건부, 세로 배치)
/// - 입력 영역 (첨부/위치 버튼 포함)
/// - SafeArea 적용 (하단)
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
  final ScrollController _scrollController = ScrollController();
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
    _scrollToBottom();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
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

  /// 메시지 목록 하단으로 자동 스크롤
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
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
    // pending 상태 + 농가 역할: 작업자 선정 화면
    if (_chatRoom.status == 'pending' && _chatRoom.role == 'farm') {
      return _buildApplicationReviewScreen();
    }

    // 나머지: 채팅 화면
    return _buildChatScreen();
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
      controller: _scrollController,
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
    // 진행중 상태일 때만 표시
    return _chatRoom.status == 'in-progress';
  }

  /// 빠른 답장 (세로 배치)
  Widget _buildQuickReplies() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: AppTheme.grey200,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 라벨
          Text(
            '빠른 답장',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey700,
            ),
          ),
          const SizedBox(height: 8),

          // 버튼 리스트 (세로)
          ..._quickReplies.map((reply) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _sendQuickReply(reply),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    backgroundColor: AppTheme.white,
                    side: BorderSide(color: AppTheme.grey300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.centerLeft,
                  ),
                  child: Text(
                    reply,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  /// 입력 영역 (첨부/위치 버튼 추가)
  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          // 첨부 버튼
          IconButton(
            onPressed: _handleAttachFile,
            icon: Icon(
              Icons.attach_file,
              size: 18,
              color: AppTheme.grey700,
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.grey200,
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(32, 32),
              maximumSize: const Size(32, 32),
            ),
          ),
          const SizedBox(width: 8),

          // 위치 버튼
          IconButton(
            onPressed: _handleShareLocation,
            icon: Icon(
              Icons.location_on,
              size: 18,
              color: AppTheme.grey700,
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.grey200,
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(32, 32),
              maximumSize: const Size(32, 32),
            ),
          ),
          const SizedBox(width: 8),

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
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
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
              size: 16,
              color: AppTheme.white,
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.grey900,
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(32, 32),
              maximumSize: const Size(32, 32),
            ),
          ),
        ],
      ),
    );
  }

  /// 첨부 파일
  void _handleAttachFile() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('첨부 기능은 추후 구현 예정입니다'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// 위치 공유
  void _handleShareLocation() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('위치 공유 기능은 추후 구현 예정입니다'),
        duration: Duration(seconds: 2),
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

    // 전송 후 스크롤
    _scrollToBottom();
  }

  /// 빠른 답장 전송
  void _sendQuickReply(String reply) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('빠른 답장 전송: "$reply" (구현 예정)'),
        duration: const Duration(seconds: 2),
      ),
    );

    // 전송 후 스크롤
    _scrollToBottom();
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
    // 확인 다이얼로그 표시
    AcceptApplicationDialog.show(
      context,
      partnerName: application.partnerName,
      onConfirm: () {
        // Phase 2: Work 생성 로직 구현
        // 1. Job 정보 가져오기
        final job = DummyData.dummyJobs.firstWhere(
          (j) => j.id == _chatRoom.jobId,
          orElse: () => throw Exception('Job not found'),
        );

        // 2. Work 객체 생성
        final newWork = Work(
          id: 'work_${DateTime.now().millisecondsSinceEpoch}',
          jobId: job.id,
          role: 'farm', // 농가 입장
          status: 'scheduled', // 예정 상태로 시작
          title: job.title,
          location: job.location,
          dateRange: job.date, // 날짜 텍스트 (예: "11.13~11.15")
          partnerName: application.partnerName,
          hourlyRate: _parsePriceToHourlyRate(job.price), // 가격 파싱
          totalHours: 0,
          progress: 0,
          logCount: 0,
          totalCost: _parsePrice(job.price), // 가격 파싱
        );

        setState(() {
          // 3. Work를 더미 데이터에 추가
          DummyData.dummyWorks.add(newWork);

          // 4. Application 상태 업데이트: pending → accepted
          final appIndex = DummyData.dummyApplications.indexWhere(
            (app) => app.id == application.id,
          );
          if (appIndex != -1) {
            DummyData.dummyApplications[appIndex] = application.copyWith(
              status: 'accepted',
              acceptedAt: DateTime.now(),
            );
          }

          // 5. ChatRoom 상태 업데이트: pending → in-progress
          final roomIndex = DummyData.dummyChatRooms.indexWhere(
            (room) => room.id == _chatRoom.id,
          );
          if (roomIndex != -1) {
            _chatRoom = _chatRoom.copyWith(status: 'in-progress');
            DummyData.dummyChatRooms[roomIndex] = _chatRoom;
          }

          // 6. 다른 신청자들 자동 거절
          for (var i = 0; i < DummyData.dummyApplications.length; i++) {
            final app = DummyData.dummyApplications[i];
            if (app.jobId == _chatRoom.jobId &&
                app.id != application.id &&
                app.status == 'pending') {
              DummyData.dummyApplications[i] = app.copyWith(
                status: 'rejected',
              );
            }
          }

          debugPrint('✅ Work created: ${newWork.id}');
          debugPrint('✅ Application accepted: ${application.id}');
          debugPrint('✅ ChatRoom status updated: ${_chatRoom.status}');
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
      },
    );
  }

  /// 가격 문자열 파싱 (예: "35만원" → 35)
  int _parsePrice(String priceText) {
    final regex = RegExp(r'(\d+)만원');
    final match = regex.firstMatch(priceText);
    if (match != null) {
      return int.parse(match.group(1)!);
    }
    return 0;
  }

  /// 시급 계산 (임시: 총 금액 / 10)
  int _parsePriceToHourlyRate(String priceText) {
    final total = _parsePrice(priceText);
    return (total / 10).ceil(); // 10시간 기준으로 시급 계산
  }

  /// 작업자 선정 화면 (pending 상태)
  Widget _buildApplicationReviewScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업자 선정'),
      ),
      body: Column(
        children: [
          // 작업 요약 카드
          _buildJobSummaryCard(),

          // 신청자 리스트 (전체 화면 활용)
          Expanded(
            child: ApplicationListWidget(
              applications: _applications,
              onReject: _handleReject,
              onAccept: _handleAccept,
            ),
          ),
        ],
      ),
    );
  }

  /// 작업 요약 카드 (작업자 선정 화면용)
  Widget _buildJobSummaryCard() {
    return Container(
      width: double.infinity,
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
          // 작업명
          Text(
            _chatRoom.jobTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 8),

          // 작업 기간 · 위치
          Row(
            children: [
              if (_chatRoom.workPeriod != null) ...[
                Icon(Icons.calendar_today, size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(
                  _chatRoom.workPeriod!,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey600,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Icon(Icons.location_on, size: 14, color: AppTheme.grey600),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _chatRoom.location,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          // 신청자 수
          if (_chatRoom.applicantCount != null &&
              _chatRoom.applicantCount! > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.people, size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(
                  '신청자 ${_chatRoom.applicantCount}명',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// 채팅 화면 (in-progress, completed 상태)
  Widget _buildChatScreen() {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _chatRoom.jobTitle,
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              _getStatusLabel(),
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.grey600,
              ),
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
          // 메시지 영역
          Expanded(
            child: _buildMessageList(),
          ),

          // 하단 영역 (빠른 답장 + 입력) - SafeArea 적용
          SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 빠른 답장 (조건부)
                if (_shouldShowQuickReplies()) _buildQuickReplies(),

                // 입력 영역
                _buildInputArea(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
