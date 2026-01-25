# Web Compatibility Fix

If you're seeing web plugin registration errors, follow these steps:

## Step 1: Clean Everything
```bash
flutter clean
rm -rf .dart_tool build .flutter-plugins .flutter-plugins-dependencies
```

## Step 2: Regenerate Plugins
```bash
flutter pub get
```

## Step 3: Clear Browser Cache
- Open Chrome DevTools (F12)
- Right-click the refresh button
- Select "Empty Cache and Hard Reload"

## Step 4: Run on Web
```bash
flutter run -d chrome
```

## Alternative: Build for Web
```bash
flutter build web
cd build/web
python3 -m http.server 8000
```

Then open http://localhost:8000 in your browser.

## If Errors Persist

The errors about undefined plugins (AppLinksPluginWeb, etc.) are usually from:
1. **Browser cache** - Clear it completely
2. **Old build files** - Make sure you ran `flutter clean`
3. **Cached dependencies** - Delete `.dart_tool` folder

## Current Dependencies

The app only uses these plugins (all web-compatible):
- `image_picker` ✅ (Web compatible)
- `shared_preferences` ✅ (Web compatible)  
- `flutter_bloc` ✅ (Web compatible)
- `http` ✅ (Web compatible)

No plugins causing the errors are in `pubspec.yaml`.


