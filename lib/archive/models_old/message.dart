enum MessageType {
  text,
  image,
  quotation,
}

class Message {
  final String messageId;
  final String chatRoomId;
  final String senderId;
  final String receiverId;
  final MessageType type;

  final String? text;
  final String? imageUrl;
  final String? quotationId;

  final DateTime createdAt;

  Message({
    required this.messageId,
    required this.chatRoomId,
    required this.senderId,
    required this.receiverId,
    required this.type,
    this.text,
    this.imageUrl,
    this.quotationId,
    required this.createdAt,
  });
}