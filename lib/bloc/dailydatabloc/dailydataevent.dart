

import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';

abstract class DailyDataEvent extends Equatable{

  @override
  List<Object>get props => [];

}

class ChangeTitie extends DailyDataEvent{

  String title;

  ChangeTitie({required this.title});
  @override
  List<Object>get props => [title];
}
class ChangeDescription extends DailyDataEvent{
  String description;
  ChangeDescription({required this.description});
  @override
  List<Object>get props => [description];
}

class AddDatedTime extends DailyDataEvent{
  final DateTime dateTime;
  AddDatedTime({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}
class AddProductImage extends DailyDataEvent{
  final String image;
  AddProductImage({required this.image});
  @override
  List<Object>get props => [image];
}

class AddProductPrice extends DailyDataEvent{
  final double price;
  AddProductPrice({required this.price});
  @override
  List<Object>get props => [price];
}

class AddDataInHive extends DailyDataEvent{}



class AddDailyData extends DailyDataEvent{
  final DailyData data;
  AddDailyData({required this.data});
  @override
  List<Object>get props => [data];
}

class DeleteDailydaydetaile extends DailyDataEvent{
  final DailyData data;
  DeleteDailydaydetaile({required this.data});
  @override
  List<Object>get props => [data];
}