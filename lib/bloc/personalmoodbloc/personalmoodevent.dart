


import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

abstract class PersonalMoodEvent extends Equatable{

  @override
  List<Object>get props => [];

}

class AddDayTitle extends PersonalMoodEvent{
 final String title;
 AddDayTitle({required this.title});
 @override
  List<Object> get props => [title];
}

class AddDayDescription extends PersonalMoodEvent{
  final String description;
  AddDayDescription({required this.description});
  @override
  List<Object> get props => [description];
}

class AddDayPercent extends PersonalMoodEvent{
  final String daypercent;
  AddDayPercent({required this.daypercent});
  @override
  List<Object> get props => [daypercent];
}

class AddDayCategry extends PersonalMoodEvent{
  final String categry;
  AddDayCategry({required this.categry});
  @override
  List<Object> get props => [categry];
}

class AddDayImage extends PersonalMoodEvent{
  final String image;
  AddDayImage({required this.image});
  @override
  List<Object> get props=> [image];
}

class AddDayDateTime extends PersonalMoodEvent{
  final DateTime dateTime;
  AddDayDateTime({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}

class AddDataInHive extends PersonalMoodEvent{}

class ShowVisibility extends PersonalMoodEvent{}

class HideVisibility extends PersonalMoodEvent{}

class AddDayDetail extends PersonalMoodEvent{
  final PersonalMood personalMood;
  AddDayDetail({required this.personalMood});
  @override
  List<Object>get props =>[personalMood];
}

class DeletePersonalUser extends PersonalMoodEvent{
  final PersonalMood mood;

  DeletePersonalUser({required this.mood});
}
