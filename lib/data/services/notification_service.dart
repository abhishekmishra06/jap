import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import '../models/jup_name_model.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  // Initialize notifications
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      // Initialize timezone
      tz.initializeTimeZones();
      
      // Android initialization settings
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      
      // iOS initialization settings
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );
      
      // Combined initialization settings
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );
      
      // Initialize plugin
      await _notifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );
      
      // Request permissions
      await _requestPermissions();
      
      _isInitialized = true;
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

  // Request notification permissions
  Future<void> _requestPermissions() async {
    try {
      // Request notification permission
      final status = await Permission.notification.request();
      
      if (status.isGranted) {
        print('Notification permission granted');
      } else {
        print('Notification permission denied');
      }
    } catch (e) {
      print('Error requesting permissions: $e');
    }
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    print('Notification tapped: ${response.payload}');
    // Handle navigation based on payload
    // You can use a router/navigator to open the specific name's detail
  }

  // Schedule a daily reminder for a Jup name
  Future<void> scheduleReminder(JupNameModel jupName) async {
    if (!jupName.hasReminder || jupName.reminderTime == null) return;
    
    try {
      await initialize();
      
      // Parse time (format: "HH:mm")
      final timeParts = jupName.reminderTime!.split(':');
      final hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);
      
      // Create notification time for today
      final now = DateTime.now();
      var scheduledDate = DateTime(now.year, now.month, now.day, hour, minute);
      
      // If the time has passed today, schedule for tomorrow
      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }
      
      // Convert to TZDateTime
      final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);
      
      // Generate unique notification ID
      final notificationId = jupName.notificationId ?? DateTime.now().millisecondsSinceEpoch ~/ 1000;
      
      // Android notification details
      const androidDetails = AndroidNotificationDetails(
        'jup_reminders',
        'Jup Reminders',
        channelDescription: 'Daily reminders for your Jup names',
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
        sound: RawResourceAndroidNotificationSound('notification_sound'),
      );
      
      // iOS notification details
      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );
      
      // Combined notification details
      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );
      
      // Schedule the notification (daily repeat)
      await _notifications.zonedSchedule(
        notificationId,
        '💖 Time for ${jupName.name}',
        'Tap to listen – Your daily Jup moment',
        tzScheduledDate,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time, // Repeat daily at same time
        payload: jupName.id,
      );
      
      print('Scheduled reminder for ${jupName.name} at ${jupName.reminderTime}');
    } catch (e) {
      print('Error scheduling reminder: $e');
    }
  }

  // Cancel a reminder
  Future<void> cancelReminder(int notificationId) async {
    try {
      await _notifications.cancel(notificationId);
      print('Cancelled reminder: $notificationId');
    } catch (e) {
      print('Error cancelling reminder: $e');
    }
  }

  // Cancel all reminders
  Future<void> cancelAllReminders() async {
    try {
      await _notifications.cancelAll();
      print('Cancelled all reminders');
    } catch (e) {
      print('Error cancelling all reminders: $e');
    }
  }

  // Show an immediate notification
  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      await initialize();
      
      const androidDetails = AndroidNotificationDetails(
        'jup_reminders',
        'Jup Reminders',
        channelDescription: 'Daily reminders for your Jup names',
        importance: Importance.high,
        priority: Priority.high,
      );
      
      const iosDetails = DarwinNotificationDetails();
      
      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );
      
      await _notifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        notificationDetails,
        payload: payload,
      );
    } catch (e) {
      print('Error showing notification: $e');
    }
  }
}
