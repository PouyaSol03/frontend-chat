import 'package:flutter/material.dart';
import '../models/chat_room.dart';

class ChatRoomScreen extends StatelessWidget {
  final ChatRoom chatRoom;
  const ChatRoomScreen({required this.chatRoom, super.key});

  @override
  Widget build(BuildContext context) {
    // For demo: We'll just show room info.
    return Scaffold(
      appBar: AppBar(
        title: Text(chatRoom.name ?? 'Chat'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Text('Messages for room ${chatRoom.id} will appear here!'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    // TODO: Send message logic (add socket code here later)
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
