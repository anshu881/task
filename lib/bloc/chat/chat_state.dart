import 'package:equatable/equatable.dart';
import '../../models/user.dart';
import '../../models/chat.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<User> users;
  final List<Chat> chatHistory;
  final Map<String, double> scrollPositions; // Preserve scroll positions

  const ChatLoaded({
    required this.users,
    required this.chatHistory,
    this.scrollPositions = const {},
  });

  ChatLoaded copyWith({
    List<User>? users,
    List<Chat>? chatHistory,
    Map<String, double>? scrollPositions,
  }) {
    return ChatLoaded(
      users: users ?? this.users,
      chatHistory: chatHistory ?? this.chatHistory,
      scrollPositions: scrollPositions ?? this.scrollPositions,
    );
  }

  @override
  List<Object?> get props => [users, chatHistory, scrollPositions];
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);

  @override
  List<Object?> get props => [message];
}
