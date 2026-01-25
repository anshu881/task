import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/user.dart';
import '../../models/chat.dart';
import '../../models/message.dart';
import '../../services/api_service.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ApiService _apiService = ApiService();
  final List<User> _users = [];
  final Map<String, Chat> _chats = {};

  ChatCubit() : super(ChatInitial()) {
    loadData();
  }

  void loadData() {
    emit(ChatLoaded(
      users: List.from(_users),
      chatHistory: _chats.values.toList()
        ..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime)),
    ));
  }

  void addUser(String name) {
    if (name.trim().isEmpty) return;

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      isOnline: false,
      lastSeen: DateTime.now().subtract(Duration(minutes: Random().nextInt(120))),
    );

    _users.add(user);
    loadData();
  }

  Chat getOrCreateChat(User user) {
    if (_chats.containsKey(user.id)) {
      return _chats[user.id]!;
    }

    final chat = Chat(
      id: user.id,
      user: user,
      messages: [],
      lastMessageTime: DateTime.now(),
      unreadCount: 0,
    );

    _chats[user.id] = chat;
    return chat;
  }

  Future<void> sendMessage(String chatId, String text) async {
    if (text.trim().isEmpty) return;

    final chat = _chats[chatId];
    if (chat == null) return;

    // Add sender message
    final senderMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text.trim(),
      timestamp: DateTime.now(),
      isSender: true,
      userId: 'current_user',
      userName: 'You',
    );

    final updatedMessages = [...chat.messages, senderMessage];
    final updatedChat = chat.copyWith(
      messages: updatedMessages,
      lastMessageTime: DateTime.now(),
      unreadCount: chat.unreadCount,
    );

    _chats[chatId] = updatedChat;
    loadData();

    // Fetch receiver message from API
    await Future.delayed(const Duration(seconds: 1));
    final receiverText = await _apiService.fetchRandomMessage();

    final receiverMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: receiverText,
      timestamp: DateTime.now(),
      isSender: false,
      userId: chat.user.id,
      userName: chat.user.name,
    );

    final finalMessages = [...updatedMessages, receiverMessage];
    final finalChat = updatedChat.copyWith(
      messages: finalMessages,
      lastMessageTime: DateTime.now(),
      unreadCount: updatedChat.unreadCount + 1,
    );

    _chats[chatId] = finalChat;
    loadData();
  }

  void updateScrollPosition(String key, double position) {
    if (state is ChatLoaded) {
      final currentState = state as ChatLoaded;
      final updatedPositions = Map<String, double>.from(currentState.scrollPositions);
      updatedPositions[key] = position;
      emit(currentState.copyWith(scrollPositions: updatedPositions));
    }
  }
}
