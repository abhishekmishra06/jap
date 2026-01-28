# Jup - Your Daily Sound Companion 💜

A modern, Gen-Z style Flutter mobile application designed as an emotional, sound-based reminder and interaction app where users connect with names through audio.

## ✨ Features

### 🎨 Modern Gen-Z UI
- **Smooth Animated Splash Screen** with gradient backgrounds (purple-pink-blue)
- **Glassmorphism Cards** with blur effects and smooth animations
- **Dark & Light Themes** with Material 3 design
- **Micro-animations** and haptic feedback for delightful interactions
- **Custom gradients** and rounded corners throughout

### 🎵 Sound & Audio
- **Text-to-Speech (TTS)** with customizable voice types:
  - Feminine Calm
  - Masculine Deep
  - Neutral Soft
  - Child-like Sweet
- **Music Player** with aesthetic vibes:
  - Lo-fi Chill
  - Romantic Soft
  - Happy Upbeat
  - Calm Ambient
  - Dreamy Aesthetic
- **Random startup sound** on app launch
- **Volume control** for all audio

### 📱 Core Functionality
- **Add/Edit Jup Names** with emoji, voice type, and music selection
- **Daily Reminders** with local notifications
- **Speak Once** - TTS speaks the selected name with calm voice
- **Play Music** - Plays looping aesthetic music with wave animations
- **Horizontal Scrollable Cards** showing all your Jup names
- **Interactive Bottom Sheet** for quick actions

### ⚙️ Settings
- Toggle Dark/Light mode
- Enable/Disable startup sound
- Set default action (Speak or Music)
- Voice-only mode
- Volume control slider

### 💾 Data Storage
- **Offline-first** - works completely offline
- **Local storage** with Hive for names and settings
- **Persistent notifications** with scheduling

## 🛠️ Technology Stack

- **Flutter** (Latest stable SDK)
- **Dart** 3.9.0+
- **Material 3** design system
- **Riverpod** for state management
- **just_audio** for audio playback
- **flutter_tts** for text-to-speech
- **Hive** for local storage
- **flutter_local_notifications** for reminders
- **flutter_animate** for animations
- **Glassmorphism** UI effects

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.5.1
  just_audio: ^0.9.39
  flutter_tts: ^4.0.2
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.3
  flutter_local_notifications: ^17.2.2
  timezone: ^0.9.4
  lottie: ^3.1.2
  flutter_animate: ^4.5.0
  glassmorphism: ^3.0.0
  intl: ^0.19.0
  path_provider: ^2.1.3
  permission_handler: ^11.3.1
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK (3.9.0 or higher)
- Android Studio / VS Code
- iOS: Xcode (for iOS development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd jup
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK: 21
- Target SDK: 34
- Permissions are automatically handled

#### iOS
- Minimum iOS: 12.0
- Add the following to `ios/Runner/Info.plist`:
  ```xml
  <key>NSMicrophoneUsageDescription</key>
  <string>This app needs microphone access for text-to-speech</string>
  <key>UIBackgroundModes</key>
  <array>
    <string>audio</string>
  </array>
  ```

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/        # App constants
│   ├── theme/           # Theme configuration
│   └── utils/           # Utility functions
├── data/
│   ├── models/          # Data models with Hive
│   ├── repositories/    # Data repositories
│   └── services/        # Audio, TTS, Notification services
├── presentation/
│   ├── providers/       # Riverpod state management
│   ├── screens/         # App screens
│   └── widgets/         # Reusable widgets
└── main.dart           # App entry point
```

## 🎯 Key Screens

### 1. Splash Screen
- Animated logo with gradient background
- Random startup sound (if enabled)
- Smooth transition to home

### 2. Home Screen
- Random greeting message
- Horizontal list of glassmorphism cards
- Each card shows: emoji, name, voice type, music vibe, and action icons
- FAB to add new names
- Settings button

### 3. Add/Edit Name Screen
- Emoji selector with grid view
- Name input field
- Voice type chips
- Music vibe chips
- Daily reminder toggle with time picker
- Save/Update button

### 4. Settings Screen
- Dark mode toggle
- Startup sound toggle
- Volume slider
- Default action dropdown
- Voice-only mode toggle
- App version info

### 5. Bottom Sheet (Name Detail)
- Large emoji display with shimmer
- Name and details
- Two main actions:
  - **Speak** button - TTS speaks the name
  - **Play Music** button - Plays music with wave animation
- Auto-close after interaction

## 🎨 Design Principles

1. **Gen-Z Aesthetic**: Modern, colorful, with smooth gradients
2. **Emotional Connection**: Personal, calm, and romantic feel
3. **Micro-interactions**: Haptic feedback, smooth animations
4. **Accessibility**: Clean typography, good contrast, readable text
5. **Offline-first**: No internet required, works completely offline

## 🔔 Notifications

The app uses local notifications with the following features:
- Daily reminders at user-selected times
- Notification format: "💖 Time for [Name] – Tap to Listen"
- Tapping notification opens the app to that name's detail
- Automatic rescheduling for daily repeats

## 🎵 Audio Files (Optional)

To add custom audio files, place them in:
- `assets/sounds/startup_1.mp3` (startup sounds)
- `assets/sounds/lofi_chill.mp3` (music vibes)
- etc.

The app currently simulates audio playback. To enable real audio:
1. Add your `.mp3` files to `assets/sounds/`
2. Update `AudioService` to load actual files
3. Update `pubspec.yaml` assets section

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📱 Building for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 💖 Acknowledgments

- Flutter team for the amazing framework
- All package maintainers
- Gen-Z community for design inspiration

## 🐛 Known Issues

- Audio files are currently simulated (you need to add actual audio files)
- TTS voices depend on device capabilities
- Some animations may vary on low-end devices

## 🔮 Future Enhancements

- [ ] Cloud sync for backup
- [ ] Share names with friends
- [ ] Custom voice recordings
- [ ] More music vibe options
- [ ] Widget support
- [ ] Apple Watch companion app
- [ ] Social features

## 📞 Support

For issues or questions, please open an issue on GitHub.

---

**Made with 💜 for Gen-Z sound lovers**

*Jup - Your Daily Sound Companion*
