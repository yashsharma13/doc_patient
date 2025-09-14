// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import '../main.dart';

// class NotificationService {
//   // 1️⃣ Instant notification
//   static Future<void> showInstantNotification(String doctorName) async {
//     const androidDetails = AndroidNotificationDetails(
//       'appointment_channel',
//       'Appointments',
//       channelDescription: 'Notifications for booked appointments',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     const platformDetails = NotificationDetails(android: androidDetails);

//     await flutterLocalNotificationsPlugin.show(
//       0,
//       'Appointment Booked',
//       'Your appointment with Dr. $doctorName is confirmed!',
//       platformDetails,
//     );
//   }

//   // notification_service.dart

//   static Future<void> showRegistrationSuccessNotification() async {
//     const androidDetails = AndroidNotificationDetails(
//       'registration_channel',
//       'Registration',
//       channelDescription: 'Notifications for successful registration',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     const platformDetails = NotificationDetails(android: androidDetails);

//     await flutterLocalNotificationsPlugin.show(
//       2, // unique id
//       'Registration Successful',
//       'Your account has been created successfully!',
//       platformDetails,
//     );
//   }

//   static Future<void> scheduleReminderNotification(
//     DateTime appointmentTime,
//     String doctorName,
//   ) async {
//     try {
//       print("🟢 scheduleReminderNotification called");
//       print("📅 Appointment Time: $appointmentTime");

//       final reminderTime = appointmentTime.subtract(const Duration(minutes: 5));
//       if (reminderTime.isBefore(DateTime.now())) {
//         print("⚠️ Reminder time already passed, skipping notification.");
//         return;
//       }

//       final scheduledTime = tz.TZDateTime.from(reminderTime, tz.local);
//       print("🕒 Converted TZDateTime: $scheduledTime");

//       await flutterLocalNotificationsPlugin.zonedSchedule(
//         1,
//         'Appointment Reminder',
//         'Your appointment with Dr. $doctorName starts in 5 minutes!',
//         scheduledTime,
//         const NotificationDetails(
//           android: AndroidNotificationDetails(
//             'reminder_channel_v2', // ✅ use fresh channel id
//             'Appointment Reminders',
//             channelDescription: 'Reminders before appointment',
//             importance: Importance.max,
//             priority: Priority.high,
//             playSound: true,
//           ),
//         ),
//         androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//         // ❌ remove matchDateTimeComponents
//       );

//       print("✅ Reminder successfully scheduled at: $scheduledTime");
//     } catch (e, stack) {
//       print("❌ Error scheduling reminder: $e");
//       print(stack);
//     }
//   }
// }
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../main.dart';
import 'package:android_intent_plus/android_intent.dart'; // ye import add karo

class NotificationService {
  /// 🔹 Request permission (Android 13+ & iOS)
  static Future<void> requestPermission() async {
    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.requestNotificationsPermission(); // ✅ updated

    final iosPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    await iosPlugin?.requestPermissions(alert: true, badge: true, sound: true);
  }

  /// 🔹 Generate unique notification ID
  static int _generateId() =>
      DateTime.now().millisecondsSinceEpoch.remainder(100000);

  /// 🔹 Instant notification (Appointment booked)
  static Future<void> showInstantNotification(String doctorName) async {
    const androidDetails = AndroidNotificationDetails(
      'appointment_channel',
      'Appointments',
      channelDescription: 'Notifications for booked appointments',
      importance: Importance.max,
      priority: Priority.high,
    );

    const platformDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      _generateId(),
      'Appointment Booked',
      'Your appointment with Dr. $doctorName is confirmed!',
      platformDetails,
    );
  }

  static Future<void> openExactAlarmSettings() async {
    const intent = AndroidIntent(
      action: 'android.settings.REQUEST_SCHEDULE_EXACT_ALARM',
    );
    await intent.launch();
  }

  /// 🔹 Registration success notification
  static Future<void> showRegistrationSuccessNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'registration_channel',
      'Registration',
      channelDescription: 'Notifications for successful registration',
      importance: Importance.max,
      priority: Priority.high,
    );

    const platformDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      _generateId(),
      'Registration Successful',
      'Your account has been created successfully!',
      platformDetails,
    );
  }

  /// 🔹 Schedule appointment reminder (5 mins before)
  static Future<void> scheduleReminderNotification(
    DateTime appointmentTime,
    String doctorName,
  ) async {
    try {
      print("🟢 scheduleReminderNotification called");
      print("📅 Appointment Time: $appointmentTime");

      final reminderTime = appointmentTime.subtract(const Duration(minutes: 5));
      if (reminderTime.isBefore(DateTime.now())) {
        print("⚠️ Reminder time already passed, skipping notification.");
        return;
      }

      final scheduledTime = tz.TZDateTime.from(reminderTime, tz.local);
      print("🕒 Converted TZDateTime: $scheduledTime");

      await flutterLocalNotificationsPlugin.zonedSchedule(
        _generateId(),
        'Appointment Reminder',
        'Your appointment with Dr. $doctorName starts in 5 minutes!',
        scheduledTime,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'reminder_channel',
            'Appointment Reminders',
            channelDescription: 'Reminders before appointment',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      print("✅ Reminder successfully scheduled at: $scheduledTime");
    } catch (e, stack) {
      print("❌ Error scheduling reminder: $e");
      print(stack);
    }
  }

  /// 🔹 Cancel a specific notification
  static Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }

  /// 🔹 Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await flutterLocalNotificationsPlugin.cancelAll();
  }
}
