


import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupstates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/data/authenticationdata/firebaseauthentications.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:hive/hive.dart';

class SignupBloc extends Bloc<SignupEvent,SignupStates>{
  final Firebaseauthentications _firebaseauthentications;
  SignupBloc(this._firebaseauthentications):super(SignupStates()){
    on<ChangeEmail>(_changeemail);
    on<ChangePassword>(_changepassword);
    on<ChangeUserName>(_changeusername);
    on<ChangeBio>(_changebio);
    on<AddProfileImage>(_addprofileimage);
    on<SignupUserAccount>(_signupuser);
    on<DataSaveInHive>(_datasavehive);
    on<ShowPassword>(_showpasswod);
    on<CheckBoxEvent>(_checkbox);
    on<LoginUser>(_loginuser);
    on<AgainInitil>(_againinitial);
    on<LogoutUser>(_logoutuser);
  }

  _changeemail(ChangeEmail event ,Emitter<SignupStates>emit){
    emit(state.copyWith(email: event.email));
  }
  _changepassword(ChangePassword event,Emitter<SignupStates>emit){
    emit(state.copyWith(password: event.password));
  }
  _changeusername(ChangeUserName event,Emitter<SignupStates>emit){
    emit(state.copyWith(username: event.username));
  }
  _changebio(ChangeBio event,Emitter<SignupStates>emit){
    emit(state.copyWith(bio: event.bio));
  }
  _addprofileimage(AddProfileImage event,Emitter<SignupStates>emit){
    emit(state.copyWith(image: event.image));
  }
 _signupuser(SignupUserAccount event,Emitter<SignupStates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));

    try{
     await _firebaseauthentications.signup(state.email, state.password);
      emit(state.copyWith(authStates: AuthStates.success,message: "Account Created Succcesfully",));

    }catch(e){
      if(e == "email-already-in-use"){
        emit(state.copyWith(authStates: AuthStates.exist));
      }else{
        emit(state.copyWith(authStates: AuthStates.failures,message: e.toString()));
      }
    }
 }

 _datasavehive(DataSaveInHive event,Emitter<SignupStates>emit){
   final data  = ProfileModel(
       username: state.username,
       email: state.email,
       password: state.password,
       bio: state.bio,
       dateTime: DateTime.now(),
       image: state.image
   );
   final box = Boxes.getprofiledata();
   box.add(data);
   data.save();
   emit(state.copyWith(message: "Data Add in Hive"));
 }

 _showpasswod(ShowPassword event,Emitter<SignupStates>emit){
    emit(state.copyWith(showpassword: !state.showpassword));
 }

  _checkbox(CheckBoxEvent event,Emitter<SignupStates>emit){
    emit(state.copyWith(checkbox: !state.checkbox));
  }

  _loginuser(LoginUser event,Emitter<SignupStates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));
    try{

      final message =await _firebaseauthentications.login(state.email, state.password);
      emit(state.copyWith(message: message,authStates: AuthStates.success));

    }catch(e){
      emit(state.copyWith(message: e.toString(),authStates: AuthStates.failures));
    }
  }

  _againinitial(AgainInitil event,Emitter<SignupStates>emit){
    emit(state.copyWith(authStates: AuthStates.initial));
  }

  _logoutuser(LogoutUser event,Emitter<SignupStates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));
    try {
      await _firebaseauthentications.logout();
      Boxes.getprofiledata().clear();
      emit(state.copyWith(message: "User Logout Succesfully",authStates: AuthStates.success));
    }catch(e){
      emit(state.copyWith(message: e.toString(),authStates: AuthStates.failures));
    }
  }

}