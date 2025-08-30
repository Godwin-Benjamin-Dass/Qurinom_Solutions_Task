import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/chat_repository.dart';
import '../models/chat_model.dart';

abstract class ChatListEvent {}

class FetchChats extends ChatListEvent {
  final String userId;
  FetchChats(this.userId);
}

abstract class ChatListState {}

class ChatListInitial extends ChatListState {}

class ChatListLoading extends ChatListState {}

class ChatListLoaded extends ChatListState {
  final List<ChatModel> chats;
  ChatListLoaded(this.chats);
}

class ChatListError extends ChatListState {
  final String message;
  ChatListError(this.message);
}

class ChatListBloc extends Bloc<ChatListEvent, ChatListState> {
  final ChatRepository? chatRepository;

  ChatListBloc(this.chatRepository) : super(ChatListInitial()) {
    // Fetch chats
    on<FetchChats>((event, emit) async {
      emit(ChatListLoading());

      final cachedChats = await chatRepository!.getCachedChats();
      if (cachedChats.isNotEmpty) {
        cachedChats.sort((a, b) =>
            b.lastMessage!.createdAt!.compareTo(a.lastMessage!.createdAt!));
        emit(ChatListLoaded(cachedChats));
      }

      try {
        final chats = await chatRepository!.getUserChats(event.userId);
        chats.sort((a, b) =>
            b.lastMessage!.createdAt!.compareTo(a.lastMessage!.createdAt!));
        emit(ChatListLoaded(chats));
      } catch (e) {
        if (cachedChats.isEmpty) {
          emit(ChatListError(e.toString()));
        }
      }
    });
  }
}
