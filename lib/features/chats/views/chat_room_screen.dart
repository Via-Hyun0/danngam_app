import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/quotation.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/chats/components/message_bubble_widget.dart';
import 'package:danngam_app/features/chats/components/quotation_card_widget.dart';
import 'package:danngam_app/features/chats/views/quotation_form_bottom_sheet.dart';

class ChatRoomScreen extends StatefulWidget {
  final String chatRoomId;

  const ChatRoomScreen({
    super.key,
    required this.chatRoomId,
  });

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Hardcoded current user for wireframe testing
  final String currentUserId = 'user3';

  late ChatRoom? chatRoom;
  late User? otherUser;
  late Job? job;
  late List<Message> messages;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    chatRoom = DummyData.getChatRoomById(widget.chatRoomId);

    if (chatRoom != null) {
      // Determine who the other user is
      final otherUserId = chatRoom!.requesterId == currentUserId
          ? chatRoom!.providerId
          : chatRoom!.requesterId;
      otherUser = DummyData.getUserById(otherUserId);

      // Load job info
      job = DummyData.jobs.firstWhere(
        (j) => j.jobId == chatRoom!.jobId,
        orElse: () => DummyData.jobs[0],
      );

      // Load messages
      messages = DummyData.getMessagesByChatRoomId(widget.chatRoomId);
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(
        Message(
          messageId: 'msg${DateTime.now().millisecondsSinceEpoch}',
          chatRoomId: widget.chatRoomId,
          senderId: currentUserId,
          receiverId: otherUser?.uid ?? '',
          type: MessageType.text,
          text: text,
          createdAt: DateTime.now(),
        ),
      );
      _messageController.clear();
    });

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _showQuotationForm() async {
    final quotation = await showModalBottomSheet<Quotation>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => QuotationFormBottomSheet(
        chatRoomId: widget.chatRoomId,
        jobId: chatRoom!.jobId,
        providerId: currentUserId,
      ),
    );

    if (quotation != null) {
      // Add quotation to dummy data
      DummyData.quotations.add(quotation);

      // Send quotation message
      setState(() {
        messages.add(
          Message(
            messageId: 'msg${DateTime.now().millisecondsSinceEpoch}',
            chatRoomId: widget.chatRoomId,
            senderId: currentUserId,
            receiverId: otherUser?.uid ?? '',
            type: MessageType.quotation,
            quotationId: quotation.quotationId,
            createdAt: DateTime.now(),
          ),
        );

        // Update chat room quotation status
        chatRoom = ChatRoom(
          chatRoomId: chatRoom!.chatRoomId,
          jobId: chatRoom!.jobId,
          requesterId: chatRoom!.requesterId,
          providerId: chatRoom!.providerId,
          quotationSent: true,
          quotationId: quotation.quotationId,
          status: chatRoom!.status,
          expiresAt: chatRoom!.expiresAt,
          lastMessageAt: DateTime.now(),
          lastMessage: '견적서가 전송되었습니다',
          createdAt: chatRoom!.createdAt,
        );
      });

      // Scroll to bottom
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('견적서가 전송되었습니다')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (chatRoom == null || otherUser == null || job == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('채팅')),
        body: const Center(child: Text('채팅방을 찾을 수 없습니다')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  otherUser!.displayName,
                  style: const TextStyle(fontSize: 17),
                ),
                const SizedBox(width: 6),
                Icon(Icons.star, size: 16, color: Colors.grey[700]),
                const SizedBox(width: 2),
                Text(
                  otherUser!.rating.toStringAsFixed(1),
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
            Text(
              job!.type,
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Job Info Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border(
                bottom: BorderSide(color: Colors.grey[300]!),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.work_outline, size: 20, color: Colors.grey[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${job!.location.address} · ${job!.budget ~/ 10000}만원',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Show quotation button for provider if not sent yet
                if (chatRoom!.providerId == currentUserId && !chatRoom!.quotationSent) ...[
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: _showQuotationForm,
                    icon: const Icon(Icons.description, size: 16),
                    label: const Text('견적서 작성', style: TextStyle(fontSize: 13)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[900],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                  ),
                ] else ...[
                  Icon(Icons.chevron_right, size: 20, color: Colors.grey[600]),
                ],
              ],
            ),
          ),

          // Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final isMyMessage = message.senderId == currentUserId;

                if (message.type == MessageType.text) {
                  return MessageBubbleWidget(
                    message: message,
                    isMyMessage: isMyMessage,
                  );
                } else if (message.type == MessageType.quotation) {
                  final quotation = DummyData.getQuotationById(message.quotationId ?? '');
                  if (quotation == null) return const SizedBox.shrink();
                  return QuotationCardWidget(quotation: quotation);
                }

                return const SizedBox.shrink();
              },
            ),
          ),

          // Message Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey[300]!),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: '메시지를 입력하세요',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: BorderSide(color: Colors.grey[700]!),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 12.0,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _sendMessage,
                    icon: Icon(Icons.send, color: Colors.grey[800]),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      padding: const EdgeInsets.all(12.0),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
