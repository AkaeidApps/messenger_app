class ContactModel {
  final String id;
  final String name;
  final String phone;
  final String avatar;
  final bool isOnline;
  final bool isRegistered;

  const ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.avatar,
    required this.isOnline,
    this.isRegistered = true,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      avatar: json['avatar'] ?? '',
      isOnline: json['isOnline'] ?? false,
      isRegistered: json['isRegistered'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'avatar': avatar,
      'isOnline': isOnline,
      'isRegistered': isRegistered,
    };
  }
}
