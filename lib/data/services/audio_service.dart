import 'package:just_audio/just_audio.dart';
import 'dart:math';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _startupPlayer = AudioPlayer();
  final AudioPlayer _musicPlayer = AudioPlayer();
  
  double _currentVolume = 0.7;
  
  // Startup sounds (simulated - you can add actual audio files)
  final List<String> _startupSounds = [
    'assets/sounds/startup_1.mp3',
    'assets/sounds/startup_2.mp3',
    'assets/sounds/startup_3.mp3',
  ];
  
  // Music vibes mapping (simulated - you can add actual audio files)
  final Map<String, String> _musicVibes = {
    'Lo-fi Chill': 'assets/sounds/lofi_chill.mp3',
    'Romantic Soft': 'assets/sounds/romantic_soft.mp3',
    'Happy Upbeat': 'assets/sounds/happy_upbeat.mp3',
    'Calm Ambient': 'assets/sounds/calm_ambient.mp3',
    'Dreamy Aesthetic': 'assets/sounds/dreamy_aesthetic.mp3',
  };

  // Set volume
  void setVolume(double volume) {
    _currentVolume = volume.clamp(0.0, 1.0);
    _startupPlayer.setVolume(_currentVolume);
    _musicPlayer.setVolume(_currentVolume);
  }
  
  // Play random startup sound
  Future<void> playStartupSound() async {
    try {
      final random = Random();
      final soundIndex = random.nextInt(_startupSounds.length);
      
      // For now, we'll use a tone generator or skip if files don't exist
      // In production, replace with actual audio files
      await _startupPlayer.setVolume(_currentVolume);
      
      // Simulated delay for startup sound
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      print('Error playing startup sound: $e');
    }
  }
  
  // Play music by vibe
  Future<void> playMusic(String musicVibe) async {
    try {
      await stopMusic(); // Stop any currently playing music
      
      final audioPath = _musicVibes[musicVibe];
      if (audioPath == null) return;
      
      // For now, simulated - replace with actual files
      await _musicPlayer.setVolume(_currentVolume);
      
      // Set looping mode
      await _musicPlayer.setLoopMode(LoopMode.one);
      
      // Simulated play
      print('Playing music: $musicVibe');
    } catch (e) {
      print('Error playing music: $e');
    }
  }
  
  // Stop music
  Future<void> stopMusic() async {
    try {
      await _musicPlayer.stop();
    } catch (e) {
      print('Error stopping music: $e');
    }
  }
  
  // Check if music is playing
  bool get isMusicPlaying => _musicPlayer.playing;
  
  // Dispose players
  Future<void> dispose() async {
    await _startupPlayer.dispose();
    await _musicPlayer.dispose();
  }
  
  // Get current music position (for UI animations)
  Stream<Duration> get positionStream => _musicPlayer.positionStream;
  
  // Get player state (for UI)
  Stream<PlayerState> get playerStateStream => _musicPlayer.playerStateStream;
}
