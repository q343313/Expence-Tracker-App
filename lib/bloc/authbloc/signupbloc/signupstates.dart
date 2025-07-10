

import 'package:equatable/equatable.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:image_picker/image_picker.dart';

class SignupStates extends Equatable{

  final String email;
  final String username;
  final String password;
  final String bio;
  final String image;
  final AuthStates authStates;
  final String message;
  final DateTime?dateTime;
  final bool showpassword;
  final bool checkbox;

  SignupStates({
   this.username = "",
   this.email = "",
   this.password = "",
   this.image = "",
   this.bio = "",
   this.authStates = AuthStates.initial,
   this.message = "" ,
    this.dateTime,
    this.checkbox = false,
    this.showpassword = false
});

  SignupStates copyWith({
     String?email,
     String?username,
     String?password,
     String?bio,
     String?image,
     AuthStates? authStates,
     String? message,
     DateTime?dateTime,
    bool?showpassword,
    bool?checkbox
}){
   return SignupStates(
     email: email??this.email,
     username:  username??this.username,
     password: password??this.password,
     bio: bio??this.bio,
     image: image??this.image,
     dateTime: dateTime??this.dateTime,
     authStates: authStates??this.authStates,
     message: message??this.message,
     showpassword: showpassword??this.showpassword,
     checkbox: checkbox??this.checkbox
   ) ;
}

  @override
  List<Object?>get props => [email,password,username,image,message,dateTime,authStates,bio,showpassword,checkbox];

}