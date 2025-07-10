


import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydataevent.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydatastates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';

class DailyDataBloc extends Bloc<DailyDataEvent,DailyDataStates>{
  DailyDataBloc():super(DailyDataStates()){
    on<ChangeTitie>(_addtitle);
    on<ChangeDescription>(_adddescription);
    on<AddProductImage>(_addproductimage);
    on<AddProductPrice>(_addproductpice);
    on<AddDatedTime>(_adddatetime);
    on<AddDataInHive>(_adddatahive);
    on<AddDailyData>(_adddailydata);
    on<DeleteDailydaydetaile>(_delete_dailydata);
  }

  _addtitle(ChangeTitie event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(title: event.title));
  }
  _adddescription(ChangeDescription event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(description: event.description));
  }
  _addproductimage(AddProductImage event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(image: event.image));
  }
  _addproductpice(AddProductPrice event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(price: event.price));
  }
  _adddatetime(AddDatedTime event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(dateTime: event.dateTime));
  }

  _adddatahive(AddDataInHive event,Emitter<DailyDataStates>emit){
    DailyData data = DailyData(
        title: state.title,
        description: state.description,
        image: state.image,
        price: state.price,
        dateTime: state.dateTime
    );
    final box = Boxes.getdailydata();
    box.add(data);
    data.save();
    emit(state.copyWith(message: "Add Data In Hive"));
  }

  _adddailydata(AddDailyData event,Emitter<DailyDataStates>emit){
    emit(state.copyWith(data: event.data));
  }

  _delete_dailydata(DeleteDailydaydetaile event,Emitter<DailyDataStates>emit)async{
    try{
      await event.data.delete();
      emit(state.copyWith(message: "Deleted Succesfully",data: null));

    }catch(e){
      emit(state.copyWith(message: "Deleted Failed"));
    }
  }

}