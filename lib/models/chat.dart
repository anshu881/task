import 'package:equatable/equatable.dart';
import 'user.dart';
import 'message.dart';

class Chat extends Equatable {
  final String id;
  final User user;
  final List<Message> messages;
  final DateTime lastMessageTime;
  final int unreadCount;

  const Chat({
    required this.id,
    required this.user,
    required this.messages,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });

  String get lastMessageText {
    if (messages.isEmpty) return 'No messages';
    return messages.last.text;
  }

  Chat copyWith({
    String? id,
    User? user,
    List<Message>? messages,
    DateTime? lastMessageTime,
    int? unreadCount,
  }) {
    return Chat(
      id: id ?? this.id,
      user: user ?? this.user,
      messages: messages ?? this.messages,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }

  @override
  List<Object?> get props => [id, user, messages, lastMessageTime, unreadCount];
}
