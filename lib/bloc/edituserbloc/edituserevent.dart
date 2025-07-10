

import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';

abstract class EditUserEvent extends Equatable{

  @override
  List<Object>get props =>[];

}

class GetUserData extends EditUserEvent{
  final DailyData user;
  GetUserData({required this.user});
  @override
  List<Object> get props => [user];
}


class EditTitle extends EditUserEvent{

  String title;

  EditTitle({required this.title});
  @override
  List<Object>get props => [title];
}
class EditDescription extends EditUserEvent{
  String description;
  EditDescription({required this.description});
  @override
  List<Object>get props => [description];
}

class EditDateTime extends EditUserEvent{
  final DateTime dateTime;
  EditDateTime({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}
class EditProductImage extends EditUserEvent{
  final String image;
  EditProductImage({required this.image});
  @override
  List<Object>get props => [image];
}

class EditProductPrice extends EditUserEvent{
  final double price;
  EditProductPrice({required this.price});
  @override
  List<Object>get props => [price];
}

class EditUserData extends EditUserEvent{}
