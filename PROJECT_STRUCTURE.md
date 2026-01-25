# AI Damage Repair Assistant - Project Structure

## Current App Structure (Clean)

### Main Entry Point
- `lib/main.dart` - App initialization with Device Preview and BLoC providers

### Models
- `lib/models/damage_scan.dart` - Damage scan state and status models
- `lib/models/repair_step.dart` - Repair step and guide models
- `lib/models/inventory_item.dart` - Inventory item model

### State Management (BLoC)
- `lib/bloc/scan/scan_cubit.dart` - Damage scanning logic
- `lib/bloc/scan/scan_state.dart` - Scanning state definitions
- `lib/bloc/inventory/inventory_cubit.dart` - Inventory management logic
- `lib/bloc/inventory/inventory_state.dart` - Inventory state definitions

### Screens
- `lib/screens/main_screen.dart` - Main screen with bottom navigation and gradient background
- `lib/screens/ai_scan_screen.dart` - Home screen with image upload
- `lib/screens/scan_damage_screen.dart` - Analysis progress screen
- `lib/screens/repair_steps_screen.dart` - Repair steps display
- `lib/screens/inventory_screen.dart` - Inventory grid view

## Dependencies

All dependencies are current and necessary:
- `flutter_bloc` - State management
- `equatable` - Value equality
- `image_picker` - Image selection
- `shared_preferences` - Local storage
- `http` - API calls
- `device_preview` - Device preview (debug only)

## Features

✅ Gradient background (blue fade)
✅ Device Preview integration
✅ Image upload and preview
✅ AI scanning simulation
✅ Repair steps display
✅ Inventory management
✅ Bottom navigation

## No Old/Unused Code

All files are part of the current AI Damage Repair Assistant app.
No legacy code or unused files remain.
