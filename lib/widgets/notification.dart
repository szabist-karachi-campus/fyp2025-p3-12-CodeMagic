import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService extends ChangeNotifier {
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   //initilize

//   Future initialize() async {
//     FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//         FlutterLocalNotificationsPlugin();

//     AndroidInitializationSettings androidInitializationSettings =
//         AndroidInitializationSettings("codemagic");

//     // IOSInitializationSettings iosInitializationSettings =
//     //     IOSInitializationSettings();

//     final InitializationSettings initializationSettings =
//         InitializationSettings(
//             android: androidInitializationSettings,
//            // iOS: iosInitializationSettings
//             );

//     await flutterLocalNotificationsPlugin.initialize(initializationSettings);
//   }

//   // //Instant Notifications
//   // Future instantNofitication() async {
//   //   var android = AndroidNotificationDetails("id", "channel");

//   //   //var ios = IOSNotificationDetails();

//   //   var platform = new NotificationDetails(android: android, iOS: ios);

//   //   await _flutterLocalNotificationsPlugin.show(
//   //       0, "Demo instant notification", "Tap to do something", platform,
//   //       payload: "Welcome to demo app");
//   // }

//   // //Image notification
//   // Future imageNotification() async {
//   //   var bigPicture = BigPictureStyleInformation(
//   //       DrawableResourceAndroidBitmap("ic_launcher"),
//   //       largeIcon: DrawableResourceAndroidBitmap("ic_launcher"),
//   //       contentTitle: "Demo image notification",
//   //       summaryText: "This is some text",
//   //       htmlFormatContent: true,
//   //       htmlFormatContentTitle: true);

//   //   var android = AndroidNotificationDetails("id", "channel", "description",
//   //       styleInformation: bigPicture);

//   //   var platform = new NotificationDetails(android: android);

//   //   await _flutterLocalNotificationsPlugin.show(
//   //       0, "Demo Image notification", "Tap to do something", platform,
//   //       payload: "Welcome to demo app");
//   // }

//   // //Stylish Notification
//   // Future stylishNotification() async {
//   //   var android = AndroidNotificationDetails("id", "channel", "description",
//   //       color: Colors.deepOrange,
//   //       enableLights: true,
//   //       enableVibration: true,
//   //       largeIcon: DrawableResourceAndroidBitmap("ic_launcher"),
//   //       styleInformation: MediaStyleInformation(
//   //           htmlFormatContent: true, htmlFormatTitle: true));

//   //   var platform = new NotificationDetails(android: android);

//   //   await _flutterLocalNotificationsPlugin.show(
//   //       0, "Demo Stylish notification", "Tap to do something", platform);
//   // }

//   //Sheduled Notification

//   Future sheduledNotification() async {
//     var interval = RepeatInterval.everyMinute;
//     var bigPicture = BigPictureStyleInformation(
//         DrawableResourceAndroidBitmap("codemagic"),
//         largeIcon: DrawableResourceAndroidBitmap("codemagic"),
//         contentTitle: "Demo image notification",
//         summaryText: "This is some text",
//         htmlFormatContent: true,
//         htmlFormatContentTitle: true);

//     var android = AndroidNotificationDetails("id", "channel",
//         styleInformation: bigPicture);

//     var platform = NotificationDetails(android: android);

//     await _flutterLocalNotificationsPlugin.periodicallyShow(
//         0,
//         "Demo Sheduled notification",
//         "Tap to do something",
//         interval,
//         platform, androidScheduleMode:AndroidScheduleMode.inexactAllowWhileIdle);
//   }

//   //Cancel notification

//   Future cancelNotification() async {
//     await _flutterLocalNotificationsPlugin.cancelAll();
//   }
// }






























class NotificationService extends ChangeNotifier {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future initialize() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings("codemagic");

    final InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future scheduledNotification() async {
    const interval = RepeatInterval.everyMinute;////Streak maintains logging in every minute

    final bigPicture = BigPictureStyleInformation(
      DrawableResourceAndroidBitmap("codemagic"),
      largeIcon: DrawableResourceAndroidBitmap("codemagic"),
      contentTitle: "Ready to Code Today? 💻",
      summaryText: "New fun video is waiting for you! Keep your streak going and level up your skills.",
      htmlFormatContent: true,
      htmlFormatContentTitle: true,
    );

    final android = AndroidNotificationDetails(
      "id",
      "channel",
      channelDescription: "Scheduled Notifications",
      styleInformation: bigPicture,
      importance: Importance.max,
      priority: Priority.high,
    );

    final platform = NotificationDetails(android: android);

    await _flutterLocalNotificationsPlugin.periodicallyShow(
      0,
      "CodeMagic",
      "CodeMagic",
      interval,
      platform,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

    Future instantNofitication() async {
    var android = AndroidNotificationDetails("id", "channel");

    //var ios = IOSNotificationDetails();

    var platform = NotificationDetails(android: android);

    await _flutterLocalNotificationsPlugin.show(
        0, "Attention!", "You will now be notified for daily reminders", platform,
        payload: "Welcome to demo app");
  }


  Future cancelNotification() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }
}
