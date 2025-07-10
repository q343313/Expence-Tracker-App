


import 'dart:io';

import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
part 'profilemodels.g.dart';

@HiveType(typeId: 0)
class ProfileModel extends HiveObject{
  
  @HiveField(0)
  final String username;
  @HiveField(1)
  final String email;
  @HiveField(2)
  final String password;
  @HiveField(3)
  final String bio;
  @HiveField(4)
  final DateTime dateTime;
  @HiveField(5)
  final String image;

  ProfileModel({
    required this.username,
    required this.email,
    required this.password,
    required this.bio,
    required this.dateTime,
    required this.image
});
  
}