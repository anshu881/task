import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chat/chat_cubit.dart';
import '../bloc/chat/chat_state.dart';
import 'users_list_tab.dart';
import 'chat_history_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0; // 0 = Users List, 1 = Chat History
  final ScrollController _usersScrollController = ScrollController();
  final ScrollController _historyScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Restore scroll positions
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _restoreScrollPositions();
    });
  }

  void _restoreScrollPositions() {
    final state = context.read<ChatCubit>().state;
    if (state is ChatLoaded) {
      final usersPosition = state.scrollPositions['users'] ?? 0.0;
      final historyPosition = state.scrollPositions['history'] ?? 0.0;
      
      if (_usersScrollController.hasClients) {
        _usersScrollController.jumpTo(usersPosition);
      }
      if (_historyScrollController.hasClients) {
        _historyScrollController.jumpTo(historyPosition);
      }
    }
  }

  void _saveScrollPosition(String key, double position) {
    context.read<ChatCubit>().updateScrollPosition(key, position);
  }

  void _showAddUserDialog() {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add User'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            hintText: 'Enter user name',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isNotEmpty) {
                context.read<ChatCubit>().addUser(name);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('User "$name" added'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    ).then((_) {
      // Dispose controller after dialog is fully dismissed
      nameController.dispose();
    });
  }

  @override
  void dispose() {
    _usersScrollController.dispose();
    _historyScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedTab,
        children: [
          // Users List Tab - AppBar scrolls away
          NestedScrollView(
            controller: _usersScrollController,
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  floating: true,
                  snap: true,
                  pinned: false,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(50),
                    child: _CustomTabSwitcher(
                      selectedIndex: _selectedTab,
                      onTabChanged: (index) {
                        setState(() {
                          _selectedTab = index;
                        });
                      },
                    ),
                  ),
                ),
              ];
            },
            body: UsersListTab(
              scrollController: _usersScrollController,
              onScroll: (position) => _saveScrollPosition('users', position),
              isNested: true,
            ),
          ),
          // Chat History Tab - AppBar stays fixed
          Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(50),
                child: _CustomTabSwitcher(
                  selectedIndex: _selectedTab,
                  onTabChanged: (index) {
                    setState(() {
                      _selectedTab = index;
                    });
                  },
                ),
              ),
            ),
            body: ChatHistoryTab(
              scrollController: _historyScrollController,
              onScroll: (position) => _saveScrollPosition('history', position),
            ),
          ),
        ],
      ),
      floatingActionButton: _selectedTab == 0
          ? FloatingActionButton(
              onPressed: _showAddUserDialog,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}

class _CustomTabSwitcher extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabChanged;

  const _CustomTabSwitcher({
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: 'Users',
              isSelected: selectedIndex == 0,
              onTap: () => onTabChanged(0),
            ),
          ),
          Expanded(
            child: _TabButton(
              label: 'Chat History',
              isSelected: selectedIndex == 1,
              onTap: () => onTabChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.grey[200] : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.black87 : Colors.grey[600],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
