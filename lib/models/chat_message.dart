class ChatMessage {
  final String text;
  final String senderId;
  final String time;

  const ChatMessage({
    required this.text,
    required this.senderId,
    required this.time,
  });
  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'senderId': senderId,
      'time': time,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      text: map['text'] ?? '',
      senderId: map['senderId'] ?? '',
      time: map['time'] ?? '',
    );
  }
}
