

import 'package:expence_tracker_app/bloc/dailydatabloc/dailydatabloc.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydataevent.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydatastates.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodbloc.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodevent.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../bloc/personalmoodbloc/personalmoodstates.dart';

class Alldailydates extends StatefulWidget {
  const Alldailydates({super.key});

  @override
  State<Alldailydates> createState() => _AlldailydatesState();
}

class _AlldailydatesState extends State<Alldailydates> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => DailyDataBloc(),
  child: Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Daily data dates",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
        actions: [
          BlocBuilder<DailyDataBloc, DailyDataStates>(
  builder: (context, states) {
    return BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
            builder: (context, state) {
              return Visibility(
                visible: state.visibility,
                child: IconButton(onPressed: () {
                  context.read<DailyDataBloc>().add(DeleteDailydaydetaile(data: states.data!));
                  context.read<PersonalMoodBloc>().add(HideVisibility());
                }, icon: Icon(Icons.delete,color: Colors.red,)),
              );
            },
          );
  },
)
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
                child: ValueListenableBuilder(
                    valueListenable: Boxes.getdailydata().listenable(),
                    builder: (context,Box box,_){
                      final data = box.values.toList().cast<DailyData>();
                      if(data.isEmpty){
                        return Center(
                          child: UiHelpers.Customtext(text: "No Data Available",
                              fontsize: 20,
                              fontfamily: "bold",
                              context: context),
                        );
                      }else{
                        return ListView.builder(itemCount: data.length,
                          itemBuilder: (context,index){
                            final value = data[index];
                            return Card(
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.textfielddarkmode
                                  : AppColors.textfieldlightmode,
                              child: BlocBuilder<DailyDataBloc, DailyDataStates>(
                                builder: (context, state) {
                                  return ListTile(
                                    onTap: (){
                                      context.read<PersonalMoodBloc>().add(HideVisibility());
                                    },
                                    onLongPress: (){
                                      context.read<DailyDataBloc>().add(AddDailyData( data: value) );
                                      context.read<PersonalMoodBloc>().add(ShowVisibility());
                                    },
                                    title: UiHelpers.Customtext(
                                        text: "${value.dateTime.day}-${value.dateTime.month}-${value.dateTime.year}",
                                        fontsize: 20,
                                        context: context),
                                    subtitle: UiHelpers.Customtext(text: value.title,
                                        fontsize: 12,
                                        context: context),
                                  );
                                },
                              ),
                            );
                          },);
                      }

                    }))
          ],
        ),
      ),
    ),
);
  }
}
