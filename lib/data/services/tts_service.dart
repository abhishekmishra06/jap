import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  TtsService._internal();

  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  // Initialize TTS
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      // Set default language
      await _flutterTts.setLanguage("en-US");
      
      // Set speech rate (slower for calm effect)
      await _flutterTts.setSpeechRate(0.45);
      
      // Set volume
      await _flutterTts.setVolume(1.0);
      
      // Set pitch (slightly higher for feminine voice)
      await _flutterTts.setPitch(1.1);
      
      _isInitialized = true;
    } catch (e) {
      print('Error initializing TTS: $e');
    }
  }

  // Speak a name with specific voice type
  Future<void> speakName(String name, String voiceType) async {
    try {
      await initialize();
      
      // Configure voice based on type
      await _configureVoice(voiceType);
      
      // Stop any current speech
      await stop();
      
      // Speak the name
      await _flutterTts.speak(name);
    } catch (e) {
      print('Error speaking name: $e');
    }
  }

  // Configure voice parameters based on type
  Future<void> _configureVoice(String voiceType) async {
    switch (voiceType) {
      case 'Feminine Calm':
        await _flutterTts.setPitch(1.15);
        await _flutterTts.setSpeechRate(0.45);
        break;
      case 'Masculine Deep':
        await _flutterTts.setPitch(0.85);
        await _flutterTts.setSpeechRate(0.40);
        break;
      case 'Neutral Soft':
        await _flutterTts.setPitch(1.0);
        await _flutterTts.setSpeechRate(0.45);
        break;
      case 'Child-like Sweet':
        await _flutterTts.setPitch(1.3);
        await _flutterTts.setSpeechRate(0.50);
        break;
      default:
        await _flutterTts.setPitch(1.1);
        await _flutterTts.setSpeechRate(0.45);
    }
  }

  // Set volume
  Future<void> setVolume(double volume) async {
    try {
      await _flutterTts.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      print('Error setting TTS volume: $e');
    }
  }

  // Stop speaking
  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (e) {
      print('Error stopping TTS: $e');
    }
  }

  // Check if currently speaking
  Future<bool> get isSpeaking async {
    try {
      // Note: FlutterTts doesn't have a direct isSpeaking getter
      // This is a workaround - you might need to track state manually
      return false;
    } catch (e) {
      return false;
    }
  }

  // Set completion handler
  void setCompletionHandler(Function() handler) {
    _flutterTts.setCompletionHandler(() {
      handler();
    });
  }

  // Set error handler
  void setErrorHandler(Function(String) handler) {
    _flutterTts.setErrorHandler((message) {
      handler(message);
    });
  }

  // Dispose
  Future<void> dispose() async {
    await _flutterTts.stop();
  }
}
