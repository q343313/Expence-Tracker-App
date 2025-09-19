//
//
//
//
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:expence_tracker_app/main.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/navigationsscreens.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// Future<void>initializenotification()async{
//   await AwesomeNotifications().initialize(
//       null, [
//      NotificationChannel(
//          channelKey: "expence_mood_app",
//          channelName: "expence_mood_app",
//          channelDescription: "This is my own created expence app",
//        channelGroupKey: "expence_mood_app",
//        playSound: true,
//        onlyAlertOnce: true,
//        channelShowBadge: true,
//        criticalAlerts: true,
//        importance: NotificationImportance.Max,
//        ledColor: Colors.blue,
//        defaultColor: Colors.red,
//      )
//   ],channelGroups: [
//     NotificationChannelGroup(
//         channelGroupKey: "expence_mood_app", channelGroupName: "Group 1")
//   ],debug: true);
//
//
//   await AwesomeNotifications().isNotificationAllowed().then((isallowes)async{
//     if(!isallowes){
//      await AwesomeNotifications().requestPermissionToSendNotifications();
//     }
//   });
//
//   await AwesomeNotifications().setListeners(
//       onActionReceivedMethod: onActionReceivedMethod,
//     onNotificationDisplayedMethod:onNotificationDisplayedMethod,
//     onDismissActionReceivedMethod:onDismissActionReceivedMethod,
//     onNotificationCreatedMethod: onNotificationCreatedMethod
//   );
// }
//
//
// Future<void>onActionReceivedMethod(ReceivedAction recievedaction)async{
//   debugPrint("Recieved Method Called");
//   final payload = recievedaction.payload??{};
//   if(payload["navigate"] == "true"){
//     MyApp.navigatorKey.currentState?.push(MaterialPageRoute(builder: (_)=>Navigationsscreens()));
//   }
// }
// Future<void>onNotificationDisplayedMethod(ReceivedNotification recivernotification)async{
//   debugPrint("Displayed Method Called");
// }
// Future<void>onDismissActionReceivedMethod(ReceivedAction recieveraction)async{
//   debugPrint("Action Method Called");
// }
// Future<void>onNotificationCreatedMethod(ReceivedNotification reccievenotification)async{
//   debugPrint("Created Method Called");
// }
//
//
// Future<void>shownotification({
//   required String title,
//   required String body,
//   final Map<String,String>?payload,
//   final ActionType actiontype = ActionType.SilentAction,
//   final NotificationLayout notificationlayout = NotificationLayout.Default,
//   final String? summary,
//  final NotificationCategory?categry,
//   final String?bigpicture,
//   final Duration?interval,
//   final bool scholed = false,
//   final List<NotificationActionButton>?actionbutton
//
// })async{
//   assert(!scholed || (scholed&& interval != null));
//   await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//           id: -1,
//           channelKey: "expence_mood_app",
//         title: title,
//         body: body,
//         payload: payload,
//         actionType: actiontype,
//         notificationLayout: notificationlayout,
//         summary: summary,
//         category: categry,
//
//       ),actionButtons: actionbutton,
//         schedule: scholed?NotificationInterval(
//             interval: interval,
//         repeats: true,
//         timeZone: await AwesomeNotifications.localTimeZoneIdentifier,):null
//   );
// }
//
//
// Future<void>show_daily_eveningnotification()async{
//   await AwesomeNotifications().createNotification(
//       content: NotificationContent(id: 1,
//           channelKey: "expence_mood_app",
//         title: "Daily Reminder",
//         body: "Don’t forget to record your expenses!"
//       ));
// }
//
// Future<void>show_morning_notification()async{
//   await AwesomeNotifications().createNotification(
//       content:NotificationContent(
//           id: 2,
//           channelKey: "expence_mood_app",
//         title: "Good Morning!",
//         body: "Start your day by checking yesterday's expenses!",
//       ) );
// }







import 'dart:ui';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/navigationsscreens.dart';
import 'package:flutter/material.dart';

import '../main.dart';

Future<void>initializeNotification()async{
  await AwesomeNotifications().initialize(
      null,
      [NotificationChannel(
          channelGroupKey: "my_first_notification",
          channelKey: "my_first_notification",
          channelName: "first notification channel",
          channelDescription: "my first message in notification",
          defaultColor: Colors.blue,
          ledColor: Colors.red,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          onlyAlertOnce: true,
          playSound: true,
          criticalAlerts: true
      )

      ],
      channelGroups: [
        NotificationChannelGroup(
            channelGroupKey: "my_first_notification",
            channelGroupName: "Group 1")
      ],debug: true);

  await AwesomeNotifications().isNotificationAllowed().then((value)async{
    if(!value){
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  });

  await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod:onNotificationCreatedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod
  );
}

Future<void>onActionReceivedMethod(ReceivedAction recievedaction)async{
  debugPrint("On Action Recied");
  final payload = recievedaction.payload??{};
  if(payload["navigate"] == "true"){
    MyApp.navigatorKey.currentState?.push(MaterialPageRoute(builder: (_)=>Navigationsscreens()));
  }
}

Future<void>onNotificationCreatedMethod(ReceivedNotification receivedNotification)async {
  debugPrint("On Notification created method");
}
Future<void>onDismissActionReceivedMethod(ReceivedAction recievedaction)async{
  debugPrint("On Notification Recieved");
}

Future<void>onNotificationDisplayedMethod(ReceivedNotification recievednotification)async{
  debugPrint("On Notification Displayed method");
}

Future<void>showNotification({
  required final String title,
  required final String body,
  final String? summary,
  final Map<String, String>? payload,
  final ActionType actiontype = ActionType.Default,
  final NotificationLayout notificationlayout = NotificationLayout.Default,
  final NotificationCategory? category,
  final String? bigpicture,
  final List<NotificationActionButton>? actionbutton,
  final bool scheduled = false,
  final Duration? interval, // in minutes
}) async {
  assert(!scheduled || (scheduled && interval != null));

  await AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: -1,
      channelKey: "my_first_notification",
      title: title,
      body: body,
      summary: summary,
      bigPicture: bigpicture,
      category: category,
      payload: payload,
      actionType: actiontype,
      notificationLayout: notificationlayout,
    ),
    actionButtons: actionbutton,
    schedule: scheduled
        ? NotificationInterval(
      interval : interval,
      timeZone: await AwesomeNotifications.localTimeZoneIdentifier,
      repeats: true,
      preciseAlarm: true,
    )
        : null,
  );
}


Future<void> scheduleDailyNotification({
  required String title,
  required String body,
  required TimeOfDay time,
  Map<String, String>? payload,
}) async {
  await AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      channelKey: "my_first_notification",
      title: title,
      body: body,
      payload: payload,
      notificationLayout: NotificationLayout.Default,
    ),
    schedule: NotificationCalendar(
      hour: time.hour,
      minute: time.minute,
      second: 0,
      millisecond: 0,
      repeats: true,
      timeZone: await AwesomeNotifications.localTimeZoneIdentifier,
    ),
  );
}


@pragma('vm:entry-point')
void showMorningNotification() {
  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: 1,
      channelKey: "my_first_notification",
      title: "🌅 Good Morning!",
      body: "Start your day by checking your expenses.",
      notificationLayout: NotificationLayout.Default,
    ),
  );
}

@pragma('vm:entry-point')
void showNightNotification() {
  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: 2,
      channelKey: "my_first_notification",
      title: "🌙 Night Reminder!",
      body: "Don't forget to log your expenses before bed.",
      notificationLayout: NotificationLayout.Default,
    ),
  );
}