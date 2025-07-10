


import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

abstract class SignupEvent extends Equatable{

  @override
  List<Object> get props => [];

}

class ChangeEmail extends SignupEvent{
  final String email;
  ChangeEmail({required this.email});
  @override
  List<Object>get props => [email];
}

class ChangePassword extends SignupEvent{
  final String password;
  ChangePassword({required this.password});
  @override
  List<Object>get props => [password];
}

class ChangeUserName extends SignupEvent{
  final String username;
  ChangeUserName({required this.username});
  @override
  List<Object>get props => [username];
}

class AddProfileImage extends SignupEvent{
  final String image;
  AddProfileImage({required this.image});
  @override
  List<Object>get props=> [image];
}

class ChangeBio extends SignupEvent{
  final String bio;
  ChangeBio({required this.bio});
  @override
  List<Object>get props => [bio];
}

class SignupUserAccount extends SignupEvent{}

class DataSaveInHive extends SignupEvent{}
class ShowPassword extends SignupEvent{}
class CheckBoxEvent extends SignupEvent{}

class LoginUser extends SignupEvent{}

class AgainInitil extends SignupEvent{}

class LogoutUser extends SignupEvent{}