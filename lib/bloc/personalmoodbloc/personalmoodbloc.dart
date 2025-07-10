


import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodevent.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodstates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

class PersonalMoodBloc extends Bloc<PersonalMoodEvent,PersonalMoodStates>{
  PersonalMoodBloc():super(PersonalMoodStates()){

    on<AddDayTitle>(_changetitle);
    on<AddDayDescription>(_changedescription);
    on<AddDayImage>(_change_image);
    on<AddDayPercent>(_percent);
    on<AddDayCategry>(_changecategry);
    on<AddDayDateTime>(_changedatetime);
    on<AddDataInHive>(_adddatainhive);
    on<ShowVisibility>(_showvisibility);
    on<HideVisibility>(_hidevisibility);
    on<AddDayDetail>(_addperson);
    on<DeletePersonalUser>(_deleteuser);

  }

  _changetitle(AddDayTitle event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(dattitle: event.title));
  }
  _changedescription(AddDayDescription event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(description: event.description));
  }
  _changecategry(AddDayCategry event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(categry: event.categry));
  }
  _change_image(AddDayImage event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(image: event.image));
  }
  _percent(AddDayPercent event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(percent: event.daypercent));
  }
  _changedatetime(AddDayDateTime event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(dateTime: event.dateTime));
  }
  _adddatainhive(AddDataInHive event,Emitter<PersonalMoodStates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));
    try{

      final data = PersonalMood(
          title: state.dattitle,
          description: state.description,
          percent: state.percent,
          dateTime: state.dateTime,
          categry: state.categry,
          image: state.image
      );

      final box = Boxes.getpersonalmoodedata();
      box.add(data);

     await Future.delayed(Duration(seconds: 3),(){
        emit(state.copyWith(authStates: AuthStates.success,visibility: false));
      });

    }catch(e){
      emit(state.copyWith(authStates: AuthStates.failures));
    }
  }

  _showvisibility(ShowVisibility event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(visibility: true));
  }
  _hidevisibility(HideVisibility event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(visibility: false));
  }

  _addperson(AddDayDetail event,Emitter<PersonalMoodStates>emit){
    emit(state.copyWith(personalMood: event.personalMood));
  }

  _deleteuser(DeletePersonalUser event,Emitter<PersonalMoodStates>emit)async{
    try {
      emit(state.copyWith(authStates: AuthStates.loading));
      await event.mood.delete();
      emit(state.copyWith(authStates: AuthStates.success, personalMood: null));
    } catch (e) {
      emit(state.copyWith(authStates: AuthStates.failures));
    }
  }
}