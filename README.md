# Mini Chat Application

A Flutter chat application with users list, chat history, and real-time messaging using open-source APIs.

## Features

- ✅ **Three Tabs**: Home (functional), Tab 2 & Tab 3 (placeholders)
- ✅ **Custom AppBar Switcher**: Scrolls away when scrolling down, reappears when scrolling up
- ✅ **Users List Tab**: 
  - Scrollable list of users with avatar initials
  - Floating Action Button to add users
  - Scroll position preservation
- ✅ **Chat History Tab**:
  - List of previous chat sessions
  - Last message and timestamp
  - Scroll position preservation
- ✅ **Chat Screen**:
  - Sender messages (right-aligned, blue bubbles)
  - Receiver messages (left-aligned, grey bubbles, fetched from API)
  - Avatar initials for both sender and receiver
  - Long press on words to see meaning (bonus feature)

## API Integration

### Receiver Messages
Uses **DummyJSON Comments API**: `https://dummyjson.com/comments?limit=10`
- Fetches random comments as receiver messages
- Fallback message if API fails

### Word Meaning (Bonus)
Uses **Dictionary API**: `https://api.dictionaryapi.dev/api/v2/entries/en/{word}`
- Long press any word in messages to see its meaning
- Shows word, part of speech, and definition

## Architecture

```
lib/
├── main.dart                    # App entry point
├── models/
│   ├── user.dart               # User model
│   ├── message.dart            # Message model
│   └── chat.dart               # Chat model
├── bloc/
│   └── chat/
│       ├── chat_cubit.dart     # Chat state management
│       └── chat_state.dart     # Chat states
├── services/
│   └── api_service.dart        # API calls
└── screens/
    ├── main_screen.dart        # Main screen with 3 tabs
    ├── home_screen.dart        # Home screen with switcher
    ├── users_list_tab.dart     # Users list tab
    ├── chat_history_tab.dart   # Chat history tab
    └── chat_screen.dart        # Chat screen
```

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Requirements Met

✅ Three tabs (Home functional, others placeholders)
✅ Custom AppBar switcher (scrolls away)
✅ Users List with FAB
✅ Chat History with last message
✅ Scroll position preservation
✅ Chat screen with sender/receiver messages
✅ API integration for receiver messages
✅ Avatar initials + bubble design
✅ Word meaning bottom sheet (bonus)

## Dependencies

- `flutter_bloc`: State management
- `equatable`: Value equality
- `http`: API requests
- `device_preview`: Device preview (debug only)
- `shared_preferences`: Local storage (for future persistence)

## Building APK

```bash
flutter build apk --release
```

## Notes

- Scroll positions are preserved when switching between Users List and Chat History tabs
- AppBar scrolls away on Users List tab but stays fixed on Chat History tab
- Receiver messages are fetched from DummyJSON API
- Long press any word in chat messages to see its dictionary meaning
