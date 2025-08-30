import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:qurinom_solutions_task/views/chat_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../repositories/chat_repository.dart';
import '../../blocs/chat_list_bloc.dart';
import '../../models/user_model.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserModel? user;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getUser();
  }

  getUser() async {
    setState(() {
      isLoading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var userJson = jsonDecode(prefs.getString('userData') ?? '')['user'];
    user = UserModel.fromJson(userJson);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${isLoading ? '' : user!.name}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              await Hive.deleteFromDisk();

              if (context.mounted) {
                Navigator.popAndPushNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : BlocProvider(
              create: (_) =>
                  ChatListBloc(ChatRepository())..add(FetchChats(user!.id!)),
              child: BlocBuilder<ChatListBloc, ChatListState>(
                builder: (context, state) {
                  if (state is ChatListLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ChatListLoaded) {
                    if (state.chats.isEmpty) {
                      return const Center(child: Text("No chats available"));
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<ChatListBloc>().add(FetchChats(user!.id!));
                      },
                      child: ListView.separated(
                        physics:
                            const AlwaysScrollableScrollPhysics(), // ensures scroll
                        itemCount: state.chats.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final chat = state.chats[index];
                          final isMe = chat.participants![0].id == user!.id;
                          final chatUser = isMe
                              ? chat.participants![1]
                              : chat.participants![0];

                          return ListTile(
                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.blue[200],
                              child: Text(
                                (chatUser.name ?? 'U')[0].toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              chatUser.name ?? 'Unknown',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              chat.lastMessage?.content ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            trailing: Text(
                              chat.lastMessage != null
                                  ? DateFormat("h:mm a, d/M").format(
                                      chat.lastMessage!.createdAt!.toLocal())
                                  : '',
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            onTap: () async {
                              var result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ChatScreen(
                                    name: isMe
                                        ? chat.participants![1].name!
                                        : chat.participants![0].name!,
                                    chatId: chat.id!,
                                    senderId: user!.id!,
                                  ),
                                ),
                              );

                              if (result == true && context.mounted) {
                                context
                                    .read<ChatListBloc>()
                                    .add(FetchChats(user!.id!));
                              }
                            },
                          );
                        },
                      ),
                    );
                  } else if (state is ChatListError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
    );
  }
}
