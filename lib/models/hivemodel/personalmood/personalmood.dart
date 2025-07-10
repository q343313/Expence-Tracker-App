



import 'package:hive/hive.dart';
part 'personalmood.g.dart';

@HiveType(typeId: 2)
class PersonalMood extends HiveObject{

  @HiveField(0)
  String title;
  @HiveField(1)
  String description;
  @HiveField(2)
  String percent;
  @HiveField(3)
  DateTime dateTime;
  @HiveField(4)
  String categry;
  @HiveField(5)
  String image;

  PersonalMood({
    required this.title,
    required this.description,
    required this.percent,
    required this.dateTime,
    required this.categry,
    required this.image
});



}