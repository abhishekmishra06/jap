import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/audio_service.dart';
import '../../data/services/tts_service.dart';

// Audio Service Provider
final audioServiceProvider = Provider<AudioService>((ref) {
  return AudioService();
});

// TTS Service Provider
final ttsServiceProvider = Provider<TtsService>((ref) {
  return TtsService();
});

// Audio Playing State Provider
final audioPlayingProvider = StateProvider<bool>((ref) => false);

// Current Playing Name Provider
final currentPlayingNameProvider = StateProvider<String?>((ref) => null);
