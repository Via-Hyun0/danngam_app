import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:intl/intl.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chatRooms = DummyData.chatRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅'),
      ),
      body: chatRooms.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    '진행 중인 채팅이 없습니다',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              itemCount: chatRooms.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return _ChatRoomTile(chatRoom: chatRooms[index]);
              },
            ),
    );
  }
}

class _ChatRoomTile extends StatelessWidget {
  final ChatRoom chatRoom;

  const _ChatRoomTile({required this.chatRoom});

  @override
  Widget build(BuildContext context) {
    final currentUserId = 'user3'; // 더미로 현재 사용자를 user3로 가정
    final isRequester = chatRoom.requesterId == currentUserId;
    final otherUserId = isRequester ? chatRoom.providerId : chatRoom.requesterId;
    final otherUser = DummyData.getUserById(otherUserId);
    final job = DummyData.jobs.firstWhere((j) => j.jobId == chatRoom.jobId);

    final timeFormat = DateFormat('HH:mm');
    final now = DateTime.now();
    final isToday = chatRoom.lastMessageAt.day == now.day &&
        chatRoom.lastMessageAt.month == now.month &&
        chatRoom.lastMessageAt.year == now.year;
    final timeText = isToday
        ? timeFormat.format(chatRoom.lastMessageAt)
        : DateFormat('MM/dd').format(chatRoom.lastMessageAt);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.grey[300],
        child: Icon(Icons.person, size: 28, color: Colors.grey[600]),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              otherUser.displayName,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          Text(
            timeText,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            job.type,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  chatRoom.lastMessage,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (chatRoom.quotationSent)
                Container(
                  margin: const EdgeInsets.only(left: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    '견적서',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      onTap: () {
        context.pushNamed(
          'chat-room',
          pathParameters: {'roomId': chatRoom.chatRoomId},
        );
      },
    );
  }
}
