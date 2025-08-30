import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_solutions_task/views/chat_screen.dart';
import 'package:qurinom_solutions_task/views/home_screen.dart';
import 'package:qurinom_solutions_task/views/login_page.dart';
import 'package:qurinom_solutions_task/blocs/chat_list_bloc.dart';
import 'package:qurinom_solutions_task/blocs/chat_bloc.dart';
import 'package:qurinom_solutions_task/repositories/chat_repository.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.isLoggedIn = false});
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    final chatRepository = ChatRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider<ChatListBloc>(
          create: (_) => ChatListBloc(chatRepository),
        ),
        BlocProvider<ChatBloc>(
          create: (_) => ChatBloc(
            repository: chatRepository,
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.white,
        ),
        initialRoute: isLoggedIn ? '/home' : '/login',
        routes: {
          '/login': (context) => const LoginPage(),
          '/home': (context) => const HomeScreen(),
          '/chat': (context) => const ChatScreen(
                name: '',
                chatId: '',
                senderId: '',
              ),
        },
      ),
    );
  }
}
