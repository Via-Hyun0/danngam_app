import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/features/chats/components/chat_list_item_widget.dart';

/// 채팅 목록 화면
/// DEV_REQUIREMENTS.md 섹션 4.4 기준
/// - 탭: 전체 / 농가 / 파트너
/// - 안 읽음 토글
/// - 채팅 리스트
class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showUnreadOnly = false;

  // 탭 정의
  final List<Map<String, String>> _tabs = [
    {'label': '전체', 'role': 'all'},
    {'label': '농가', 'role': 'farm'},
    {'label': '파트너', 'role': 'partner'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// 현재 선택된 역할 가져오기
  String get _selectedRole {
    return _tabs[_tabController.index]['role']!;
  }

  /// 필터링된 채팅방 목록
  List<ChatRoom> get _filteredChatRooms {
    // 1. 역할별 필터링
    List<ChatRoom> rooms = DummyData.getChatRoomsByRole(_selectedRole);

    // 2. 안 읽음 필터링
    if (_showUnreadOnly) {
      rooms = DummyData.getUnreadChatRooms(rooms);
    }

    return rooms;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅'),
        bottom: TabBar(
          controller: _tabController,
          onTap: (_) => setState(() {}),
          tabs: _tabs.map((tab) => Tab(text: tab['label'])).toList(),
          labelColor: AppTheme.grey900,
          unselectedLabelColor: AppTheme.grey500,
          indicatorColor: AppTheme.grey900,
          indicatorWeight: 2,
        ),
      ),
      body: Column(
        children: [
          // 안 읽음 토글
          _buildUnreadToggle(),

          // 채팅 리스트
          Expanded(
            child: _buildChatList(),
          ),
        ],
      ),
    );
  }

  /// 안 읽음 토글
  Widget _buildUnreadToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          Checkbox(
            value: _showUnreadOnly,
            onChanged: (value) {
              setState(() {
                _showUnreadOnly = value ?? false;
              });
            },
            activeColor: AppTheme.grey900,
          ),
          Text(
            '안 읽은 메시지만 보기',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey800,
            ),
          ),
        ],
      ),
    );
  }

  /// 채팅 리스트
  Widget _buildChatList() {
    final chatRooms = _filteredChatRooms;

    if (chatRooms.isEmpty) {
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
              _showUnreadOnly ? '안 읽은 메시지가 없습니다' : '채팅이 없습니다',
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
      itemCount: chatRooms.length,
      itemBuilder: (context, index) {
        final chatRoom = chatRooms[index];
        return ChatListItemWidget(
          chatRoom: chatRoom,
          onTap: () => _navigateToChatRoom(chatRoom),
        );
      },
    );
  }

  /// 채팅방으로 이동
  void _navigateToChatRoom(ChatRoom chatRoom) {
    // TODO: Uncomment after ChatRoomScreen implementation
    // context.pushNamed('chat-room', pathParameters: {'roomId': chatRoom.id});

    // Temporary: Show SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('채팅방 "${chatRoom.jobTitle}"로 이동 (구현 예정)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
