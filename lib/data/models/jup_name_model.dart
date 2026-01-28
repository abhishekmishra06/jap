import 'package:hive/hive.dart';

part 'jup_name_model.g.dart';

@HiveType(typeId: 0)
class JupNameModel extends HiveObject {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String emoji;
  
  @HiveField(3)
  String voiceType;
  
  @HiveField(4)
  String musicVibe;
  
  @HiveField(5)
  bool hasReminder;
  
  @HiveField(6)
  String? reminderTime; // Format: "HH:mm"
  
  @HiveField(7)
  DateTime createdAt;
  
  @HiveField(8)
  DateTime updatedAt;
  
  @HiveField(9)
  int? notificationId;
  
  @HiveField(10)
  int counter;
  
  @HiveField(11)
  int? targetCount;
  
  @HiveField(12)
  String? selectedSong;

  JupNameModel({
    required this.id,
    required this.name,
    required this.emoji,
    required this.voiceType,
    required this.musicVibe,
    this.hasReminder = false,
    this.reminderTime,
    required this.createdAt,
    required this.updatedAt,
    this.notificationId,
    this.counter = 0,
    this.targetCount,
    this.selectedSong,
  });
  
  // Create a copy with updated fields
  JupNameModel copyWith({
    String? id,
    String? name,
    String? emoji,
    String? voiceType,
    String? musicVibe,
    bool? hasReminder,
    String? reminderTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? notificationId,
    int? counter,
    int? targetCount,
    String? selectedSong,
  }) {
    return JupNameModel(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      voiceType: voiceType ?? this.voiceType,
      musicVibe: musicVibe ?? this.musicVibe,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderTime: reminderTime ?? this.reminderTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      notificationId: notificationId ?? this.notificationId,
      counter: counter ?? this.counter,
      targetCount: targetCount ?? this.targetCount,
      selectedSong: selectedSong ?? this.selectedSong,
    );
  }
  
  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'emoji': emoji,
      'voiceType': voiceType,
      'musicVibe': musicVibe,
      'hasReminder': hasReminder,
      'reminderTime': reminderTime,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'notificationId': notificationId,
      'counter': counter,
      'targetCount': targetCount,
      'selectedSong': selectedSong,
    };
  }
  
  // Create from JSON
  factory JupNameModel.fromJson(Map<String, dynamic> json) {
    return JupNameModel(
      id: json['id'],
      name: json['name'],
      emoji: json['emoji'],
      voiceType: json['voiceType'],
      musicVibe: json['musicVibe'],
      hasReminder: json['hasReminder'] ?? false,
      reminderTime: json['reminderTime'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      notificationId: json['notificationId'],
      counter: json['counter'] ?? 0,
      targetCount: json['targetCount'],
      selectedSong: json['selectedSong'],
    );
  }
}
