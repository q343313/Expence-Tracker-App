


import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';

class DailyDataStates extends Equatable{
  final String title;
  final String description;
  final String image;
  final double price;
  final DateTime dateTime;
  final String message;
  final DailyData?data;

  DailyDataStates({
    this.title = "",
    this.description = "",
    this.image = "",
    this.data,
    this.price = 0.0,
    this.message = "",
    DateTime?datetime
}):dateTime =datetime?? DateTime.now();


  DailyDataStates copyWith({
    String?title,
     String?description,
     String?image,
    DailyData?data,
     double?price,
    String?message,
     DateTime?dateTime
}){
    return DailyDataStates(
      title: title??this.title,
      description:description??this.description,
      image: image??this.image,
      price: price??this.price,
      data: data??this.data,
      message: message??this.message,
      datetime: dateTime??this.dateTime

    );
  }

  @override
  List<Object?> get props => [title,description,image,dateTime,price,data];
}