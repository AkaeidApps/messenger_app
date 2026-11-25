class ChatModel {
  final String id;
  final String name;
  final String avatar;
  final String lastMessage;
  final DateTime time;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;
  final String? groupId;

  const ChatModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isOnline,
    required this.isGroup,
    this.groupId,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
      lastMessage: json['lastMessage'] ?? '',
      time: json['time'] != null
          ? DateTime.parse(json['time'])
          : DateTime.now(),
      unreadCount: json['unreadCount'] ?? 0,
      isOnline: json['isOnline'] ?? false,
      isGroup: json['isGroup'] ?? false,
      groupId: json['groupId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'lastMessage': lastMessage,
      'time': time.toIso8601String(),
      'unreadCount': unreadCount,
      'isOnline': isOnline,
      'isGroup': isGroup,
      'groupId': groupId,
    };
  }
}
