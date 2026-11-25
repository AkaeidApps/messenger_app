enum MessageType { text, image, video, audio, document, location, contact }

enum MessageStatus { sending, sent, delivered, read, failed }

class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String senderAvatar;
  final MessageType type;
  final String content;
  final String? mediaUrl;
  final String? thumbnailUrl;
  final int? fileSize;
  final String? fileName;
  final Duration? audioDuration;
  final MessageStatus status;
  final DateTime timestamp;
  final bool isFromCurrentUser;
  final String? replyToId;
  final Map<String, dynamic>? metadata;

  const MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    required this.senderAvatar,
    required this.type,
    required this.content,
    this.mediaUrl,
    this.thumbnailUrl,
    this.fileSize,
    this.fileName,
    this.audioDuration,
    required this.status,
    required this.timestamp,
    required this.isFromCurrentUser,
    this.replyToId,
    this.metadata,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? '',
      chatId: json['chatId'] ?? '',
      senderId: json['senderId'] ?? '',
      senderName: json['senderName'] ?? '',
      senderAvatar: json['senderAvatar'] ?? '',
      type: MessageType.values[json['type'] ?? 0],
      content: json['content'] ?? '',
      mediaUrl: json['mediaUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      fileSize: json['fileSize'],
      fileName: json['fileName'],
      audioDuration: json['audioDuration'] != null
          ? Duration(milliseconds: json['audioDuration'])
          : null,
      status: MessageStatus.values[json['status'] ?? 0],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      isFromCurrentUser: json['isFromCurrentUser'] ?? false,
      replyToId: json['replyToId'],
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'senderName': senderName,
      'senderAvatar': senderAvatar,
      'type': type.index,
      'content': content,
      'mediaUrl': mediaUrl,
      'thumbnailUrl': thumbnailUrl,
      'fileSize': fileSize,
      'fileName': fileName,
      'audioDuration': audioDuration?.inMilliseconds,
      'status': status.index,
      'timestamp': timestamp.toIso8601String(),
      'isFromCurrentUser': isFromCurrentUser,
      'replyToId': replyToId,
      'metadata': metadata,
    };
  }
}
