enum MessageType { text, voice }

class ChatMessage {
  final String senderId;
  final String time;
  final MessageType type;
  final String? text;
  final String? voiceBase64;
  final int? voiceDuration;

  ChatMessage({
    required this.senderId,
    required this.time,
    required this.type,
    this.text,
    this.voiceBase64,
    this.voiceDuration,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'time': time,
      'type': type.name,
      'text': text,
      'voiceBase64': voiceBase64,
      'voiceDuration': voiceDuration,
    };
  }
factory ChatMessage.fromMap(Map<String, dynamic> map) {
  final rawType = map['type'];

  return ChatMessage(
    senderId: map['senderId'],
    time: map['time'] ?? '',
    type: rawType == null
        ? MessageType.text
        : MessageType.values.byName(rawType),
    text: map['text'],
    voiceBase64: map['voiceBase64'],
    voiceDuration: map['voiceDuration'],
  );
}

}
