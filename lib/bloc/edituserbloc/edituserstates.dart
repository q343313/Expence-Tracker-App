


import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';

class EditUserStates extends Equatable{

 final String title;
 final DailyData?user;
 final String description;
 final double price;
 final String image;
 final DateTime dateTime;


 EditUserStates({
   this.title = "",
   this.description ="",
   this.price = 0.0,
   this.image = "",
   this.user ,
   DateTime?dateTime
}):dateTime = dateTime??DateTime.now();


 EditUserStates copyWith({
   String?title,
   String?description,
   String?image,
   double?price,
   DailyData?user,
   DateTime?dateTime
 }){
   return EditUserStates(
       title: title??this.title,
       description:description??this.description,
       image: image??this.image,
       price: price??this.price,
       user: user??this.user,
       dateTime: dateTime??this.dateTime

   );
 }

 @override
 List<Object?> get props => [title,description,image,dateTime,price,user];
}