import 'package:hive_flutter/hive_flutter.dart';
import '../models/jup_name_model.dart';
import '../models/app_settings_model.dart';
import '../../core/constants/app_constants.dart';

class LocalRepository {
  static final LocalRepository _instance = LocalRepository._internal();
  factory LocalRepository() => _instance;
  LocalRepository._internal();

  Box<JupNameModel>? _jupNamesBox;
  Box<AppSettingsModel>? _settingsBox;

  // Initialize Hive and open boxes
  Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(JupNameModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(AppSettingsModelAdapter());
    }
    
    // Open boxes
    _jupNamesBox = await Hive.openBox<JupNameModel>(AppConstants.jupNamesBox);
    _settingsBox = await Hive.openBox<AppSettingsModel>(AppConstants.settingsBox);
  }

  // Jup Names CRUD Operations
  
  Future<List<JupNameModel>> getAllJupNames() async {
    return _jupNamesBox?.values.toList() ?? [];
  }

  Future<JupNameModel?> getJupNameById(String id) async {
    return _jupNamesBox?.values.firstWhere(
      (name) => name.id == id,
      orElse: () => throw Exception('Name not found'),
    );
  }

  Future<void> addJupName(JupNameModel jupName) async {
    await _jupNamesBox?.put(jupName.id, jupName);
  }

  Future<void> updateJupName(JupNameModel jupName) async {
    await _jupNamesBox?.put(jupName.id, jupName);
  }

  Future<void> deleteJupName(String id) async {
    await _jupNamesBox?.delete(id);
  }

  Future<void> deleteAllJupNames() async {
    await _jupNamesBox?.clear();
  }

  // Settings Operations
  
  Future<AppSettingsModel> getSettings() async {
    final settings = _settingsBox?.get('settings');
    if (settings == null) {
      // Create default settings
      final defaultSettings = AppSettingsModel();
      await saveSettings(defaultSettings);
      return defaultSettings;
    }
    return settings;
  }

  Future<void> saveSettings(AppSettingsModel settings) async {
    await _settingsBox?.put('settings', settings);
  }

  // Watch for changes
  
  Stream<List<JupNameModel>> watchJupNames() {
    return _jupNamesBox!.watch().map((_) => getAllJupNames()).asyncMap((event) => event);
  }

  Stream<AppSettingsModel> watchSettings() {
    return _settingsBox!.watch().map((_) => getSettings()).asyncMap((event) => event);
  }
  
  // Close boxes
  Future<void> close() async {
    await _jupNamesBox?.close();
    await _settingsBox?.close();
  }
}
