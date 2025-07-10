



import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/themebloc/themestates.dart';

class ThemeCubit extends Cubit<ThemeStates>{
  ThemeCubit():super(LightThemeState());

  toggletheme(){
    if(state is LightThemeState){
      emit(DarkThemeStates());
    }else{
      emit(LightThemeState());
    }
  }

  onlylighttheme(){
    if(state is DarkThemeStates){
      emit(LightThemeState());
    }else{
      emit(LightThemeState());
    }
  }

  onlydarktheme(){
    if(state is LightThemeState){
      emit(DarkThemeStates());
    }else{
      emit(DarkThemeStates());
    }
  }

}