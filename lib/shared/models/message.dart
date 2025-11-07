enum MessageType {
  text,
  system,
  image,
}

class Message {
  final String id;
  final String chatRoomId;
  final String senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;
  final bool isMine;
  final MessageType type;

  const Message({
    required this.id,
    required this.chatRoomId,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    required this.isMine,
    this.type = MessageType.text,
  });
}
