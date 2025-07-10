


import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

class PersonalMoodStates extends Equatable{

  final String dattitle;
  final String description;
  final String percent;
  final String categry;
  final String image;
  final AuthStates authStates;
  final DateTime dateTime;
  final List<String> moodlist;
  final bool visibility;
  final PersonalMood?personalMood;

  PersonalMoodStates({
    this.dattitle = "",
    this.description = "",
    this.percent = "",
    this.image = "",
    this.personalMood,
    this.visibility = false,
    this.categry = "Happy",
    this.moodlist =const ['Happy', 'Sad', 'Excited', 'Angry', 'Relaxed', 'Tired', 'Focused', 'Stressed',],
    this.authStates = AuthStates.initial,
    DateTime?dateTime
}):dateTime = dateTime??DateTime.now();

  PersonalMoodStates copyWith({
    String?dattitle,
    String?description,
    String?percent,
    String?categry,
    String?image,
    bool?visibility,
    AuthStates?authStates,
    List<String>?moodlist,
    DateTime?dateTime,
    PersonalMood?personalMood

}){
    return PersonalMoodStates(
    dattitle: dattitle??this.dattitle,
      description: description??this.description,
      categry: categry??this.categry,
      image: image??this.image,
      visibility: visibility??this.visibility,
      authStates: authStates??this.authStates,
      percent: percent??this.percent,
      dateTime: dateTime??this.dateTime,
      moodlist: moodlist??this.moodlist,
      personalMood: personalMood??this.personalMood
    );
}

  @override
  List<Object?> get props => [dattitle,description,image,categry,percent,dateTime,authStates,moodlist,visibility,personalMood];
}