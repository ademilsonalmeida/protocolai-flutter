import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../domain/brasilia_time.dart';
import '../../domain/models/reminder.dart';

/// Notificações locais do sistema.
abstract interface class ReminderScheduler {
  /// Prepara o serviço e devolve a reclamação do lembrete que abriu o
  /// aplicativo, se foi o caso. [onOpened] recebe os toques seguintes.
  Future<String?> initialize(void Function(String complaintId) onOpened);

  /// Pede a permissão do sistema. Falso quando a pessoa recusa.
  Future<bool> requestPermission();

  /// Troca todos os lembretes agendados pelos informados.
  Future<void> replaceAll(List<Reminder> reminders);

  Future<void> cancelAll();
}

class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler(this._plugin);

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'deadlines',
      'Prazos',
      channelDescription: 'Lembretes de prazos perto de vencer ou vencidos.',
    ),
    iOS: DarwinNotificationDetails(),
  );

  final FlutterLocalNotificationsPlugin _plugin;

  @override
  Future<String?> initialize(void Function(String complaintId) onOpened) async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        // A permissão só é pedida quando a pessoa ativa os lembretes.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload case final complaintId?) {
          onOpened(complaintId);
        }
      },
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    return launch != null && launch.didNotificationLaunchApp
        ? launch.notificationResponse?.payload
        : null;
  }

  @override
  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    final isGranted =
        await android?.requestNotificationsPermission() ??
        await ios?.requestPermissions(alert: true, sound: true);
    return isGranted ?? false;
  }

  @override
  Future<void> replaceAll(List<Reminder> reminders) async {
    await cancelAll();
    for (final (id, reminder) in reminders.indexed) {
      await _plugin.zonedSchedule(
        id: id,
        title: reminder.title,
        body: reminder.body,
        scheduledDate: toBrasilia(reminder.at),
        notificationDetails: _details,
        // Alguns minutos de diferença não importam, e o alarme exato exigiria
        // outra permissão.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: reminder.complaintId,
      );
    }
  }

  // Um lembrete já exibido continua na central até a pessoa descartá-lo.
  @override
  Future<void> cancelAll() => _plugin.cancelAllPendingNotifications();
}
