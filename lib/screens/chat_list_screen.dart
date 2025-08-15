import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/chat_room.dart';
import 'chat_room_screen.dart';

class ChatListScreen extends StatefulWidget {
  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late Future<List<ChatRoom>> chats;

  @override
  void initState() {
    super.initState();
    chats = ApiService().getUserChatRooms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Chats'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                chats = ApiService().getUserChatRooms();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<ChatRoom>>(
        future: chats,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text('Error: ${snapshot.error}'));
          if (!snapshot.hasData || snapshot.data!.isEmpty)
            return Center(child: Text('No chats. Start a new chat!'));

          final rooms = snapshot.data!;
          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (context, i) {
              final room = rooms[i];
              return ListTile(
                leading: Icon(room.isGroup ? Icons.group : Icons.person),
                title: Text(room.name ?? room.users.map((u) => u['user']['username']).join(', ')),
                subtitle: Text(room.lastMessage ?? ''),
                trailing: room.lastMessageTime != null
                    ? Text(
                    "${room.lastMessageTime!.hour}:${room.lastMessageTime!.minute.toString().padLeft(2, '0')}")
                    : null,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatRoomScreen(chatRoom: room),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to contacts screen to start new chat
        },
        child: Icon(Icons.chat),
      ),
    );
  }
}
