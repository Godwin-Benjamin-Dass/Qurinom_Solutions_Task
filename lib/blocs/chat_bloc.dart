import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_solutions_task/models/chat_message_model.dart';
import 'package:qurinom_solutions_task/repositories/chat_repository.dart';

// Events
abstract class ChatEvent {}

class LoadMessages extends ChatEvent {
  final String chatId;
  LoadMessages(this.chatId);
}

class SendMessageEvent extends ChatEvent {
  final String chatId;
  final String senderId;
  final String content;
  SendMessageEvent(this.chatId, this.senderId, this.content);
}

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<ChatMessageModel> messages;
  ChatLoaded(this.messages);
}

class ChatError extends ChatState {
  final String error;
  ChatError(this.error);
}

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repository;
  List<ChatMessageModel> _messages = [];

  ChatBloc({required this.repository}) : super(ChatInitial()) {
    on<LoadMessages>((event, emit) async {
      emit(ChatLoading());
      try {
        _messages = await repository.getMessages(event.chatId);
        emit(ChatLoaded(List.from(_messages)));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });

    on<SendMessageEvent>((event, emit) async {
      try {
        final message = await repository.sendMessage(
          chatId: event.chatId,
          senderId: event.senderId,
          content: event.content,
        );

        _messages.add(message);
        emit(ChatLoaded(List.from(_messages)));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });
  }
}
