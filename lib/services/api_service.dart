import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_room.dart';

class ApiService {
  static const String baseUrl = 'http://YOUR_PC_IP:3000'; // Set this!

  Future<List<ChatRoom>> getUserChatRooms() async {
    final prefs = await SharedPreferences.getInstance();
    final jwt = prefs.getString('jwt');
    final userId = prefs.getInt('userId');

    final res = await http.get(
      Uri.parse('$baseUrl/chat/user/$userId/rooms'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    if (res.statusCode == 200) {
      final List<dynamic> data = jsonDecode(res.body);
      return data.map((e) => ChatRoom.fromJson(e)).toList();
    }
    throw Exception('Failed to fetch chats');
  }
}
