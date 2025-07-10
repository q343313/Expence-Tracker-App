


import 'package:equatable/equatable.dart';

import '../../models/hivemodel/personalmood/personalmood.dart';

abstract class EditPersonmoodEvent extends Equatable{

  @override
  List<Object>get props => [];

}

class EditDayTitle extends EditPersonmoodEvent{
  final String title;
  EditDayTitle({required this.title});
  @override
  List<Object> get props => [title];
}

class EditDayDescription extends EditPersonmoodEvent{
  final String description;
  EditDayDescription({required this.description});
  @override
  List<Object> get props => [description];
}

class EditDayPercent extends EditPersonmoodEvent{
  final String daypercent;
  EditDayPercent({required this.daypercent});
  @override
  List<Object> get props => [daypercent];
}

class EditDayCategry extends EditPersonmoodEvent{
  final String categry;
  EditDayCategry({required this.categry});
  @override
  List<Object> get props => [categry];
}

class EditDayImage extends EditPersonmoodEvent{
  final String image;
  EditDayImage({required this.image});
  @override
  List<Object> get props=> [image];
}

class EditAddDayDetail extends EditPersonmoodEvent{
  final PersonalMood personalMood;
  EditAddDayDetail({required this.personalMood});
  @override
  List<Object>get props =>[personalMood];
}

class EditDateDetail extends EditPersonmoodEvent{}