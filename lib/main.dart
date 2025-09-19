


import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:device_preview/device_preview.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
import 'package:expence_tracker_app/bloc/editpersobloc/editpersonbloc.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagesbloc.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodbloc.dart';
import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
import 'package:expence_tracker_app/bloc/themebloc/themestates.dart';
import 'package:expence_tracker_app/data/authenticationdata/firebaseauthentications.dart';
import 'package:expence_tracker_app/domain/constants/appthemes.dart';
import 'package:expence_tracker_app/firebase_options.dart';
import 'package:expence_tracker_app/repository/screens/splash_screens/splashscreens.dart';
import 'package:expence_tracker_app/utils/imageutiles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

import 'models/hivemodel/dailydata/dailydata.dart';
import 'models/hivemodel/personalmood/personalmood.dart';
import 'models/hivemodel/profilemodels.dart';
import 'notification/shownotifications.dart';

void main()async{

  WidgetsFlutterBinding.ensureInitialized();

  var directry = await getApplicationDocumentsDirectory();
  Hive.init(directry.path);
  Hive.registerAdapter(ProfileModelAdapter());
  Hive.openBox<ProfileModel>("profile");

  Hive.registerAdapter(DailyDataAdapter());
  Hive.openBox<DailyData>("dailydata");

  Hive.registerAdapter(PersonalMoodAdapter());
  Hive.openBox<PersonalMood>("personalmood");


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  await initializeNotification();
  // await AndroidAlarmManager.initialize();

  runApp(MyApp());

  // await AndroidAlarmManager.periodic(
  // Duration(hours: 24),
  //   1001,
  //   showMorningNotification,
  //   startAt: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 21),
  //   exact: true,
  //   wakeup: true,
  //   rescheduleOnReboot: true,
  // );
  //
  // await AndroidAlarmManager.periodic(
  //     Duration(hours: 24),
  //     1002,
  //     showNightNotification,
  //   startAt: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 8),
  //   wakeup: true,
  //   exact: true,
  //   rescheduleOnReboot: true,
  // );
}

class MyApp extends StatelessWidget{
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  @override
  Widget build(BuildContext context) {
   return MultiBlocProvider(providers: [
     BlocProvider(create: (_)=>ThemeCubit()),
     BlocProvider(create: (_)=>SignupBloc(Firebaseauthentications())),
     BlocProvider(create: (_)=>ImageBloc(ImageUtiles())),
     BlocProvider(create: (_)=>Editpersonbloc()),
     BlocProvider(create: (_)=>PersonalMoodBloc()),
     BlocProvider(create: (_)=>DataBloc())
   ],
       child: BlocBuilder<ThemeCubit,ThemeStates>(builder: (context,state){
         return MaterialApp(
           debugShowCheckedModeBanner: false,
           theme: state is LightThemeState?AppThemes.lightthememode: AppThemes.darkthememode,
           title: "Expense Tracker App",
           home: Splashscreens(),
         );
       }));
  }

}