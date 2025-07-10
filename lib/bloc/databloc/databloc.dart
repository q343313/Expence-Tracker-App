


import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/databloc/dataevent.dart';
import 'package:expence_tracker_app/bloc/databloc/datastates.dart';

class DataBloc extends Bloc<DataEvent,DataStates>{
  DataBloc():super(DataStates()){
    on<AddData>(_addailydata);
    on<AddMoodData>(_addpersonmooddata);
  }

  _addailydata(AddData event,Emitter<DataStates>emit){
    emit(state.copyWith(data: event.data));
  }
  _addpersonmooddata(AddMoodData event,Emitter<DataStates>emit){
    emit(state.copyWith(personalMood: event.personalMood));
  }
}