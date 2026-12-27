import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  LocalNotificationService() : _plugin = FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const String sosChannelId = 'homeey_sos_critical';
  static const String sosChannelName = 'Darurat SOS Homeey';

  Future<void> init() async {
    if (_initialized || kIsWeb) return;
    try {
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );
      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
      );
      await _plugin.initialize(settings: settings);
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      _initialized = true;
    } catch (e) {
      debugPrint('[LocalNotificationService] Init skipped: $e');
    }
  }

  Future<void> showSosAlert({
    required int reportNumber,
    required String reportType,
    required String unitLocation,
    String? note,
  }) async {
    if (kIsWeb) return;
    if (!_initialized) await init();
    try {
      const androidDetails = AndroidNotificationDetails(
        sosChannelId,
        sosChannelName,
        channelDescription:
            'Peringatan darurat SOS real-time untuk Pos Keamanan Homeey',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
        ticker: 'DARURAT SOS HOMEEY',
      );
      const darwinDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        interruptionLevel: InterruptionLevel.critical,
      );
      const details = NotificationDetails(
        android: androidDetails,
        iOS: darwinDetails,
      );

      final body =
          '$reportType di Unit $unitLocation${(note != null && note.isNotEmpty) ? '. $note' : ''}';
      await _plugin.show(
        id: reportNumber,
        title: 'Panggilan Darurat dari Unit $unitLocation',
        body: body,
        notificationDetails: details,
      );
    } catch (e) {
      debugPrint('[LocalNotificationService] Show SOS failed: $e');
    }
  }
}
