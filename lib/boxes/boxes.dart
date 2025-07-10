

import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:hive/hive.dart';

class Boxes {
  static Box<ProfileModel>getprofiledata()=>Hive.box<ProfileModel>("profile");
  static Box<DailyData>getdailydata()=>Hive.box<DailyData>("dailydata");
  static Box<PersonalMood>getpersonalmoodedata()=>Hive.box<PersonalMood>("personalmood");
}