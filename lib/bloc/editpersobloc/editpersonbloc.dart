




import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/editpersobloc/editpersonmoodevent.dart';
import 'package:expence_tracker_app/bloc/editpersobloc/editpersonmoodstates.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodevent.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodstates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';

class Editpersonbloc extends Bloc<EditPersonmoodEvent,Editpersonmoodstates>{
  Editpersonbloc():super(Editpersonmoodstates()){

    on<EditDayTitle>(_changetitle);
    on<EditDayDescription>(_changedescription);
    on<EditDayImage>(_change_image);
    on<EditDayPercent>(_percent);
    on<EditDayCategry>(_changecategry);
    on<EditAddDayDetail>(_addperson);
    on<EditDateDetail>(_edituser);

  }

  _changetitle(EditDayTitle event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(dattitle: event.title));
  }
  _changedescription(EditDayDescription event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(description: event.description));
  }
  _changecategry(EditDayCategry event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(categry: event.categry));
  }
  _change_image(EditDayImage event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(image: event.image));
  }
  _percent(EditDayPercent event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(percent: event.daypercent));
  }
  _addperson(EditAddDayDetail event,Emitter<Editpersonmoodstates>emit){
    emit(state.copyWith(personalMood: event.personalMood));
  }


  _edituser(EditDateDetail event,Emitter<Editpersonmoodstates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));

    try {

     final user  = state.personalMood;
     final title = (state.dattitle == null||state.dattitle.isEmpty)?user!.title:state.dattitle;
     final description = (state.description == null||state.description.isEmpty)?user!.description:state.description;
     final image = (state.image == null||state.image.isEmpty)?user!.image:state.image;
     final categry = (state.categry == null||state.categry.isEmpty)?user!.categry:state.categry;
     final percent = (state.percent == null||state.percent.isEmpty)?user!.percent:state.percent;

     user?.title = title;
     user?.description = description;
     user?.categry  =categry;
     user?.image = image;
     user?.percent = percent;

     user?.save();
    await Future.delayed(Duration(seconds: 3),(){
       emit(state.copyWith(authStates: AuthStates.success));
     });


    }catch(e){
      emit(state.copyWith(authStates: AuthStates.failures));
    }
  }


}