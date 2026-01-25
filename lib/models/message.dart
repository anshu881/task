import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isSender;
  final String userId;
  final String userName;

  const Message({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isSender,
    required this.userId,
    required this.userName,
  });

  String get userInitial => userName.isNotEmpty ? userName[0].toUpperCase() : '?';

  String get formattedTime {
    final hour = timestamp.hour > 12 ? timestamp.hour - 12 : timestamp.hour;
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final period = timestamp.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  List<Object?> get props => [id, text, timestamp, isSender, userId, userName];
}
