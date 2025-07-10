





import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

class Editpersonmoodstates extends Equatable{

  final String dattitle;
  final String description;
  final String percent;
  final String categry;
  final String image;
  final AuthStates authStates;
  final List<String> moodlist;
  final PersonalMood?personalMood;

  Editpersonmoodstates({
    this.dattitle = "",
    this.description = "",
    this.percent = "",
    this.image = "",
    this.personalMood,
    this.categry = "Happy",
    this.moodlist =const ['Happy', 'Sad', 'Excited', 'Angry', 'Relaxed', 'Tired', 'Focused', 'Stressed',],
    this.authStates = AuthStates.initial,
  });

  Editpersonmoodstates copyWith({
    String?dattitle,
    String?description,
    String?percent,
    String?categry,
    String?image,
    AuthStates?authStates,
    List<String>?moodlist,
    PersonalMood?personalMood

  }){
    return Editpersonmoodstates(
        dattitle: dattitle??this.dattitle,
        description: description??this.description,
        categry: categry??this.categry,
        image: image??this.image,
        authStates: authStates??this.authStates,
        percent: percent??this.percent,
        moodlist: moodlist??this.moodlist,
        personalMood: personalMood??this.personalMood
    );
  }

  @override
  List<Object?> get props => [dattitle,description,image,categry,percent,authStates,moodlist,personalMood];
}