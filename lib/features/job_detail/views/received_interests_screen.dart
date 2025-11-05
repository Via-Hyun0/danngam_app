import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/job_detail/components/interest_card_widget.dart';
import 'package:go_router/go_router.dart';

class ReceivedInterestsScreen extends StatefulWidget {
  final String jobId;

  const ReceivedInterestsScreen({super.key, required this.jobId});

  @override
  State<ReceivedInterestsScreen> createState() => _ReceivedInterestsScreenState();
}

class _ReceivedInterestsScreenState extends State<ReceivedInterestsScreen> {
  late List<Interest> interests;
  late Job job;

  @override
  void initState() {
    super.initState();
    // Load interests for this job
    interests = DummyData.getInterestsByJobId(widget.jobId);
    // Load job details
    job = DummyData.jobs.firstWhere((j) => j.jobId == widget.jobId);
  }

  void _handleChatPressed(Interest interest) {
    // TODO: Create chat room and update interest status
    // For now, show a snackbar
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        titlePadding: EdgeInsets.zero,
        contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
        actionsPadding: const EdgeInsets.all(16),
        title: Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  '채팅 시작',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                color: Colors.grey[600],
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),
        content: Text(
          '${DummyData.getUserById(interest.userId).displayName}님과 채팅을 시작하시겠습니까?\n\n'
          '채팅방이 생성되고 7일간 유효합니다.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[800],
            height: 1.5,
          ),
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _createChatRoomAndNavigate(context, interest);
              },
              child: const Text('시작하기'),
            ),
          ),
        ],
      ),
    );
  }

  void _createChatRoomAndNavigate(BuildContext context, Interest interest) {
    // TODO: Firebase 연동 시 실제 로직으로 교체
    // 현재는 와이어프레임용 임시 구현

    // 1. 임시 chatRoomId 생성 (interest ID 기반)
    final chatRoomId = 'chat_${interest.interestId}';

    // 2. Interest 업데이트 (Firebase 연동 시 실제 구현)
    // - interest.status = InterestStatus.accepted
    // - interest.chatRoomId = chatRoomId

    // 3. ChatRoom 생성 (Firebase 연동 시 실제 구현)
    // - chatRooms 컬렉션에 새 문서 생성

    // 4. 채팅방으로 네비게이션
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${DummyData.getUserById(interest.userId).displayName}님과의 채팅방이 생성되었습니다'
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    // 와이어프레임: 기존 더미 채팅방으로 이동
    // (실제로는 새로 생성된 chatRoomId로 이동해야 함)
    final existingChatRoom = DummyData.chatRooms.firstWhere(
      (room) => room.jobId == interest.jobId,
      orElse: () => DummyData.chatRooms.first,
    );

    context.pushNamed('chat-room', pathParameters: {
      'roomId': existingChatRoom.chatRoomId,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('받은 관심'),
      ),
      body: interests.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    '아직 관심을 표시한 파트너가 없습니다',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Job Info Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.type,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${job.cropName} · ${job.location.address}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${interests.length}명이 관심을 표시했습니다',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // Interest List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: interests.length,
                    itemBuilder: (context, index) {
                      final interest = interests[index];
                      return InterestCard(
                        interest: interest,
                        onChatPressed: () => _handleChatPressed(interest),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
