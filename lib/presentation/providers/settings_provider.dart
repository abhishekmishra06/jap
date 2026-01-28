import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/app_settings_model.dart';
import '../../data/repositories/local_repository.dart';
import '../../data/services/audio_service.dart';
import '../../data/services/tts_service.dart';

// Settings Provider
final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettingsModel>((ref) {
  final repository = ref.watch(localRepositoryProvider);
  return SettingsNotifier(repository);
});

// Local Repository Provider
final localRepositoryProvider = Provider<LocalRepository>((ref) {
  return LocalRepository();
});

class SettingsNotifier extends StateNotifier<AppSettingsModel> {
  final LocalRepository _repository;
  
  SettingsNotifier(this._repository) : super(AppSettingsModel()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final settings = await _repository.getSettings();
    state = settings;
    
    // Apply volume to services
    AudioService().setVolume(settings.volumeLevel);
    await TtsService().setVolume(settings.volumeLevel);
  }

  Future<void> toggleDarkMode() async {
    final newSettings = state.copyWith(isDarkMode: !state.isDarkMode);
    await _saveSettings(newSettings);
  }

  Future<void> toggleStartupSound() async {
    final newSettings = state.copyWith(startupSoundEnabled: !state.startupSoundEnabled);
    await _saveSettings(newSettings);
  }

  Future<void> setDefaultAction(String action) async {
    final newSettings = state.copyWith(defaultAction: action);
    await _saveSettings(newSettings);
  }

  Future<void> toggleVoiceOnlyMode() async {
    final newSettings = state.copyWith(voiceOnlyMode: !state.voiceOnlyMode);
    await _saveSettings(newSettings);
  }

  Future<void> setVolume(double volume) async {
    final newSettings = state.copyWith(volumeLevel: volume);
    await _saveSettings(newSettings);
    
    // Apply to services
    AudioService().setVolume(volume);
    await TtsService().setVolume(volume);
  }

  Future<void> _saveSettings(AppSettingsModel newSettings) async {
    await _repository.saveSettings(newSettings);
    state = newSettings;
  }
}

// Theme Mode Provider
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
});
