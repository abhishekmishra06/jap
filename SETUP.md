# 🚀 Setup Guide for Jup App

## Quick Start

### 1. Prerequisites Check
Ensure you have the following installed:
- Flutter SDK (3.9.0+)
- Dart SDK (3.9.0+)
- Android Studio or VS Code
- Xcode (for iOS, macOS only)

Check your Flutter installation:
```bash
flutter doctor -v
```

### 2. Clone & Setup

```bash
# Navigate to the project directory
cd jup

# Get all dependencies
flutter pub get

# Generate Hive type adapters
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run the App

```bash
# For Android
flutter run

# For iOS (macOS only)
flutter run -d ios

# For a specific device
flutter devices
flutter run -d <device-id>
```

## 📱 Platform-Specific Setup

### Android Setup

1. **Minimum Requirements**
   - Minimum SDK: 21 (Android 5.0)
   - Target SDK: 34 (Android 14)
   - Compile SDK: 34

2. **Permissions** (already configured in AndroidManifest.xml)
   - POST_NOTIFICATIONS
   - SCHEDULE_EXACT_ALARM
   - VIBRATE
   - RECEIVE_BOOT_COMPLETED
   - WAKE_LOCK

3. **Build APK**
   ```bash
   flutter build apk --release
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`

4. **Build App Bundle** (for Play Store)
   ```bash
   flutter build appbundle --release
   ```

### iOS Setup

1. **Minimum Requirements**
   - iOS 12.0 or higher
   - Xcode 14.0+

2. **Permissions** (already configured in Info.plist)
   - NSMicrophoneUsageDescription
   - UIBackgroundModes (audio, fetch)

3. **Provisioning Profile**
   - Open `ios/Runner.xcworkspace` in Xcode
   - Set your development team
   - Update bundle identifier if needed

4. **Build iOS**
   ```bash
   flutter build ios --release
   ```

## 🎵 Adding Custom Audio Files (Optional)

The app currently simulates audio. To add real audio:

1. **Create audio files** (MP3 format recommended)
   - Startup sounds: `startup_1.mp3`, `startup_2.mp3`, `startup_3.mp3`
   - Music vibes: `lofi_chill.mp3`, `romantic_soft.mp3`, etc.

2. **Place files in:**
   ```
   assets/sounds/
   ├── startup_1.mp3
   ├── startup_2.mp3
   ├── startup_3.mp3
   ├── lofi_chill.mp3
   ├── romantic_soft.mp3
   ├── happy_upbeat.mp3
   ├── calm_ambient.mp3
   └── dreamy_aesthetic.mp3
   ```

3. **Update AudioService** (`lib/data/services/audio_service.dart`)
   - Uncomment actual audio loading code
   - Use `AudioSource.asset()` to load files

Example:
```dart
await _musicPlayer.setAsset('assets/sounds/lofi_chill.mp3');
await _musicPlayer.play();
```

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Run with Debug Mode
```bash
flutter run --debug
```

### Run with Profile Mode
```bash
flutter run --profile
```

## 🐛 Troubleshooting

### Issue: "Hive adapter not found"
**Solution:**
```bash
dart run build_runner build --delete-conflicting-outputs
flutter clean
flutter pub get
```

### Issue: "Notification permission denied"
**Solution:**
- Android: Go to Settings > Apps > Jup > Notifications > Enable
- iOS: Settings > Jup > Notifications > Allow Notifications

### Issue: "Audio not playing"
**Solution:**
- Ensure device volume is up
- Check app volume in settings
- For custom audio: verify audio files exist in `assets/sounds/`

### Issue: "Build fails on iOS"
**Solution:**
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter build ios
```

### Issue: "Gradle build fails"
**Solution:**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

## 📊 Performance Optimization

### Release Build Optimizations
```bash
# Android
flutter build apk --release --split-per-abi

# iOS
flutter build ios --release --no-codesign
```

### Reduce App Size
1. Enable R8/ProGuard (Android)
2. Use `--split-per-abi` for Android
3. Remove unused dependencies
4. Compress audio files

## 🔧 Development Tips

### Hot Reload
Press `r` in terminal or click hot reload in IDE

### Hot Restart
Press `R` in terminal or click hot restart in IDE

### Clear All Data
```bash
flutter clean
rm -rf build/
```

### Check App Size
```bash
flutter build apk --analyze-size
flutter build ios --analyze-size
```

## 📝 Code Generation

When you modify Hive models:
```bash
dart run build_runner build --delete-conflicting-outputs
```

Watch mode for development:
```bash
dart run build_runner watch --delete-conflicting-outputs
```

## 🎨 Customization

### Change App Name
1. Update `name` in `pubspec.yaml`
2. Android: Update `android:label` in `AndroidManifest.xml`
3. iOS: Update `CFBundleDisplayName` in `Info.plist`

### Change App Icon
1. Add your icon to `assets/images/icon.png`
2. Use flutter_launcher_icons package
3. Run `flutter pub run flutter_launcher_icons:main`

### Change Theme Colors
Edit: `lib/core/theme/app_colors.dart`

### Change Gradients
Edit gradient definitions in `AppColors` class

## 🚀 Deployment

### Android Play Store
1. Generate signing key
2. Update `android/app/build.gradle`
3. Build app bundle: `flutter build appbundle --release`
4. Upload to Play Console

### iOS App Store
1. Setup provisioning in Xcode
2. Archive in Xcode
3. Upload to App Store Connect
4. Submit for review

## 📦 Dependencies Update

```bash
# Check outdated packages
flutter pub outdated

# Upgrade all packages
flutter pub upgrade

# Upgrade major versions
flutter pub upgrade --major-versions
```

## 🆘 Support

- Check [Flutter Documentation](https://docs.flutter.dev)
- Check package documentation on [pub.dev](https://pub.dev)
- Open an issue on GitHub

## ✅ Pre-Release Checklist

- [ ] All tests passing
- [ ] No console errors/warnings
- [ ] Tested on multiple devices
- [ ] Notifications working
- [ ] Audio playback working
- [ ] Dark/Light theme working
- [ ] Settings persisting
- [ ] Icons and assets loading
- [ ] Permissions granted
- [ ] Performance acceptable

---

**Happy Coding! 💜**
