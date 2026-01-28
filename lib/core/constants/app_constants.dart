import '../../data/models/jup_name_model.dart';

class AppConstants {
  // App Info
  static const String appName = 'Jup';
  static const String appTagline = 'Your Daily Sound Companion';
  
  // Hive Box Names
  static const String jupNamesBox = 'jup_names_box';
  static const String settingsBox = 'settings_box';
  
  // Shared Preferences Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyStartupSound = 'startup_sound_enabled';
  static const String keyDefaultAction = 'default_action';
  static const String keyVoiceOnlyMode = 'voice_only_mode';
  static const String keyVolume = 'volume_level';
  
  // Audio Settings
  static const double defaultVolume = 0.7;
  static const int audioFadeDuration = 500; // milliseconds
  
  // Animation Durations
  static const int splashDuration = 3000; // milliseconds
  static const int cardAnimationDelay = 100; // milliseconds
  static const int microAnimationDuration = 300; // milliseconds
  
  // UI Constants
  static const double cardBorderRadius = 20.0;
  static const double buttonBorderRadius = 16.0;
  static const double glassMorphismBlur = 10.0;
  static const double glassMorphismOpacity = 0.2;
  
  // Greeting Messages
  static const List<String> greetings = [
    'Hey 👋 Today\'s Jup Names',
    'Hello! 💜 Your Sound World',
    'Welcome Back! 🎵 Your Names',
    'Hi there! 💖 Time to Connect',
  ];
  
  // Voice Types
  static const List<String> voiceTypes = [
    'Feminine Calm',
    'Masculine Deep',
    'Neutral Soft',
    'Child-like Sweet',
  ];
  
  // Music Vibes
  static const List<String> musicVibes = [
    'Lo-fi Chill',
    'Romantic Soft',
    'Happy Upbeat',
    'Calm Ambient',
    'Dreamy Aesthetic',
  ];
  
  // Available Songs
  static const Map<String, String> availableSongs = {
    'Peaceful Flute': 'assets/sounds/010912023311768.mp3',
    'Divine Chant': 'assets/sounds/divine_chant.mp3',
  };
  
  static List<String> getSongNames() {
    return availableSongs.keys.toList();
  }
  
  // Emojis for Names
  static const List<String> nameEmojis = [
    '💜', '💖', '🌸', '🌺', '🦋', 
    '✨', '🌙', '⭐', '💫', '🌈',
    '🎵', '🎶', '🎀', '💝', '🌹'
  ];
  
  // Default Action Types
  static const String actionSpeak = 'speak';
  static const String actionMusic = 'music';
  
  // Notification Channel
  static const String notificationChannelId = 'jup_reminders';
  static const String notificationChannelName = 'Jup Reminders';
  static const String notificationChannelDescription = 'Daily reminders for your Jup names';
  
  // Pre-defined Names
  static JupNameModel getDefaultRadhaName() {
    return JupNameModel(
      id: 'radha_default_001',
      name: 'Radha',
      emoji: '💖',
      voiceType: 'Feminine Calm',
      musicVibe: 'Romantic Soft',
      hasReminder: false,
      counter: 0,
      targetCount: 108,
      selectedSong: 'Peaceful Flute',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
