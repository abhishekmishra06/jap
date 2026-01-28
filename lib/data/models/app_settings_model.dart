import 'package:hive/hive.dart';

part 'app_settings_model.g.dart';

@HiveType(typeId: 1)
class AppSettingsModel extends HiveObject {
  @HiveField(0)
  bool isDarkMode;
  
  @HiveField(1)
  bool startupSoundEnabled;
  
  @HiveField(2)
  String defaultAction; // 'speak' or 'music'
  
  @HiveField(3)
  bool voiceOnlyMode;
  
  @HiveField(4)
  double volumeLevel;

  AppSettingsModel({
    this.isDarkMode = true,
    this.startupSoundEnabled = true,
    this.defaultAction = 'speak',
    this.voiceOnlyMode = false,
    this.volumeLevel = 0.7,
  });
  
  // Create a copy with updated fields
  AppSettingsModel copyWith({
    bool? isDarkMode,
    bool? startupSoundEnabled,
    String? defaultAction,
    bool? voiceOnlyMode,
    double? volumeLevel,
  }) {
    return AppSettingsModel(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      startupSoundEnabled: startupSoundEnabled ?? this.startupSoundEnabled,
      defaultAction: defaultAction ?? this.defaultAction,
      voiceOnlyMode: voiceOnlyMode ?? this.voiceOnlyMode,
      volumeLevel: volumeLevel ?? this.volumeLevel,
    );
  }
  
  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'isDarkMode': isDarkMode,
      'startupSoundEnabled': startupSoundEnabled,
      'defaultAction': defaultAction,
      'voiceOnlyMode': voiceOnlyMode,
      'volumeLevel': volumeLevel,
    };
  }
  
  // Create from JSON
  factory AppSettingsModel.fromJson(Map<String, dynamic> json) {
    return AppSettingsModel(
      isDarkMode: json['isDarkMode'] ?? true,
      startupSoundEnabled: json['startupSoundEnabled'] ?? true,
      defaultAction: json['defaultAction'] ?? 'speak',
      voiceOnlyMode: json['voiceOnlyMode'] ?? false,
      volumeLevel: json['volumeLevel'] ?? 0.7,
    );
  }
}
