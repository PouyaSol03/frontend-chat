class ChatRoom {
  final int id;
  final String? name;
  final bool isGroup;
  final List<dynamic> users;
  final String? lastMessage;
  final DateTime? lastMessageTime;

  ChatRoom({
    required this.id,
    this.name,
    required this.isGroup,
    required this.users,
    this.lastMessage,
    this.lastMessageTime,
  });

  factory ChatRoom.fromJson(Map<String, dynamic> json) {
    return ChatRoom(
      id: json['id'],
      name: json['name'],
      isGroup: json['isGroup'],
      users: json['users'] ?? [],
      lastMessage: json['messages'] != null && json['messages'].isNotEmpty
          ? json['messages'][0]['content']
          : null,
      lastMessageTime: json['messages'] != null && json['messages'].isNotEmpty
          ? DateTime.parse(json['messages'][0]['createdAt'])
          : null,
    );
  }
}
