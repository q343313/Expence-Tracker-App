

import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

abstract class DataEvent extends Equatable{

  @override
  List<Object>get props => [];
}

class AddData extends DataEvent{
  final DailyData data;
  AddData({required this.data});
  @override
  List<Object>get props => [data];
}


class AddMoodData extends DataEvent{
  final PersonalMood personalMood;
  AddMoodData({required this.personalMood});
  @override
  List<Object>get props => [personalMood];
}