import 'dart:ui';

import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final bool isOnline;
  final DateTime? lastSeen;

  const User({
    required this.id,
    required this.name,
    this.isOnline = false,
    this.lastSeen,
  });

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';

  // Get avatar color based on initial
  // Default: Purple for Users List
  Color get avatarColor {
    final colors = [
      const Color(0xFF9C27B0), // Purple
      const Color(0xFF7B1FA2), // Dark Purple
      const Color(0xFFBA68C8), // Light Purple
      const Color(0xFF9C27B0), // Purple
      const Color(0xFF7B1FA2), // Dark Purple
    ];
    final index = initial.codeUnitAt(0) % colors.length;
    return colors[index];
  }

  // Green avatar color for Chat History
  Color get chatHistoryAvatarColor {
    final colors = [
      const Color(0xFF4CAF50), // Green
      const Color(0xFF66BB6A), // Light Green
      const Color(0xFF388E3C), // Dark Green
      const Color(0xFF4CAF50), // Green
      const Color(0xFF66BB6A), // Light Green
    ];
    final index = initial.codeUnitAt(0) % colors.length;
    return colors[index];
  }

  @override
  List<Object?> get props => [id, name, isOnline, lastSeen];
}
