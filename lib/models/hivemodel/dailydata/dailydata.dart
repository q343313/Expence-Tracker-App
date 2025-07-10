


import 'package:hive/hive.dart';
part 'dailydata.g.dart';

@HiveType(typeId: 1)
class DailyData extends HiveObject{

  @HiveField(0)
  String title;
  @HiveField(1)
  String description;
  @HiveField(2)
  String image;
  @HiveField(3)
  double price;
  @HiveField(4)
  DateTime dateTime;

  DailyData({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
    required this.dateTime
});


}