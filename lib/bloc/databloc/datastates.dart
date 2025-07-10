


import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

class DataStates extends Equatable{
  final DailyData?data;
  final PersonalMood?personalMood;

 const DataStates({
    this.data,
    this.personalMood
});

  DataStates copyWith({
    DailyData?data,
     PersonalMood?personalMood
}){
    return DataStates(
      data: data??this.data,
      personalMood: personalMood??this.personalMood
    );
  }


  @override
  List<Object?>get props => [data,personalMood];

}