import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:intl/intl.dart';

enum ChatFilter { all, partners, farmers }

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  ChatFilter _selectedFilter = ChatFilter.all;
  final String currentUserId = 'user3';

  List<ChatRoom> _getFilteredChatRooms() {
    final chatRooms = DummyData.chatRooms;

    if (_selectedFilter == ChatFilter.all) {
      return chatRooms;
    } else if (_selectedFilter == ChatFilter.partners) {
      // 파트너스와의 채팅 (내가 요청자)
      return chatRooms.where((room) => room.requesterId == currentUserId).toList();
    } else {
      // 농가와의 채팅 (내가 제공자)
      return chatRooms.where((room) => room.providerId == currentUserId).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatRooms = _getFilteredChatRooms();

    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅'),
      ),
      body: Column(
        children: [
          // FilterChip 영역
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _buildFilterChip('전체', ChatFilter.all),
                const SizedBox(width: 8),
                _buildFilterChip('파트너스', ChatFilter.partners),
                const SizedBox(width: 8),
                _buildFilterChip('농가', ChatFilter.farmers),
              ],
            ),
          ),
          const Divider(height: 1),
          // 리스트 영역
          Expanded(
            child: chatRooms.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          _selectedFilter == ChatFilter.all
                              ? '진행 중인 채팅이 없습니다'
                              : _selectedFilter == ChatFilter.partners
                                  ? '파트너스와의 채팅이 없습니다'
                                  : '농가와의 채팅이 없습니다',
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
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, ChatFilter filter) {
    final isSelected = _selectedFilter == filter;
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: isSelected ? Colors.white : Colors.grey[700],
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() => _selectedFilter = filter);
        }
      },
      showCheckmark: false,
      backgroundColor: Colors.grey[100],
      selectedColor: Colors.grey[800],
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? Colors.grey[800]! : Colors.grey[300]!,
          width: 1,
        ),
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

    // 상대방 역할 정보
    final roleLabel = isRequester ? '파트너스' : '농가';
    final roleIcon = isRequester ? Icons.agriculture : Icons.home;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      tileColor: isRequester ? Colors.white : Colors.grey[50],
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.grey[300],
            child: Icon(Icons.person, size: 28, color: Colors.grey[600]),
          ),
          // 역할 배지
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isRequester ? Colors.grey[800] : Colors.grey[600],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                roleIcon,
                size: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      title: Row(
        children: [
          Text(
            otherUser.displayName,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 6),
          // 역할 태그
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isRequester ? Colors.grey[700] : Colors.grey[500],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              roleLabel,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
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
              fontWeight: FontWeight.w500,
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
