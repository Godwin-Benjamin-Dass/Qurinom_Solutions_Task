import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import 'package:qurinom_solutions_task/models/chat_message_model.dart';

import '../models/chat_model.dart';

class ChatRepository {
  final String baseUrl = "http://45.129.87.38:6065";

  Future<List<ChatModel>> getUserChats(String userId) async {
    final url = Uri.parse("$baseUrl/chats/user-chats/$userId");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List chats = data;

      final chatList = chats.map((chat) => ChatModel.fromJson(chat)).toList();

      final box = await Hive.openBox('chat_cache');
      await box.put('user_chats', chats);

      return chatList;
    } else {
      throw Exception("Failed to load chats: ${response.body}");
    }
  }

  Future<List<ChatModel>> getCachedChats() async {
    final box = await Hive.openBox('chat_cache');
    final cachedData = box.get('user_chats');

    if (cachedData != null) {
      return (cachedData as List)
          .map((chat) => ChatModel.fromJson(Map<String, dynamic>.from(chat)))
          .toList();
    }
    return [];
  }

  Future<List<ChatMessageModel>> getMessages(String chatId) async {
    final url = Uri.parse("$baseUrl/messages/get-messagesformobile/$chatId");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List messages = data;
      return messages.map((m) => ChatMessageModel.fromJson(m)).toList();
    } else {
      throw Exception("Failed to load messages: ${response.body}");
    }
  }

  Future<ChatMessageModel> sendMessage({
    required String chatId,
    required String senderId,
    required String content,
  }) async {
    final url = Uri.parse("$baseUrl/messages/sendMessage");
    final body = {
      "chatId": chatId,
      "senderId": senderId,
      "content": content,
      "messageType": "text",
      "fileUrl": ""
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return ChatMessageModel.fromJson(data);
    } else {
      throw Exception("Failed to send message: ${response.body}");
    }
  }
}
