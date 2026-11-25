enum CallType { incoming, outgoing, missed }

class CallModel {
  final String id;
  final String contactName;
  final String contactAvatar;
  final CallType type;
  final Duration duration;
  final DateTime timestamp;

  const CallModel({
    required this.id,
    required this.contactName,
    required this.contactAvatar,
    required this.type,
    required this.duration,
    required this.timestamp,
  });

  factory CallModel.fromJson(Map<String, dynamic> json) {
    return CallModel(
      id: json['id'] ?? '',
      contactName: json['contactName'] ?? '',
      contactAvatar: json['contactAvatar'] ?? '',
      type: CallType.values[json['type'] ?? 0],
      duration: Duration(milliseconds: json['duration'] ?? 0),
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'contactName': contactName,
      'contactAvatar': contactAvatar,
      'type': type.index,
      'duration': duration.inMilliseconds,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
