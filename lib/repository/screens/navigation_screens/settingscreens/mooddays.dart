import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodbloc.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodevent.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodstates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

class Mooddays extends StatefulWidget {
  const Mooddays({super.key});

  @override
  State<Mooddays> createState() => _MooddaysState();
}

class _MooddaysState extends State<Mooddays> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "All mood days",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
        actions: [
          BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
            builder: (context, state) {
              return Visibility(
                visible: state.visibility,
                child: IconButton(onPressed: () {
                  context.read<PersonalMoodBloc>().add(DeletePersonalUser(mood: state.personalMood!));
                  context.read<PersonalMoodBloc>().add(HideVisibility());
                }, icon: Icon(Icons.delete,color: Colors.red,)),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 10,),
            Expanded(
              child: ValueListenableBuilder(
                  valueListenable: Boxes.getpersonalmoodedata().listenable(),
                  builder: (context, Box box, _) {
                    final data = box.values.toList().cast<PersonalMood>();
                    if(data.isEmpty){
                      return Center(
                        child: UiHelpers.Customtext(text: "No Mood data available",
                            fontsize: 20,
                            fontfamily: "bold",
                            context: context),
                      );
                    }else{
                      return ListView.builder(itemCount: data.length,
                        itemBuilder: (context, index) {
                          final value = data[index];
                          return Card(
                            color: Theme
                                .of(context)
                                .brightness == Brightness.dark
                                ? AppColors.textfielddarkmode
                                : AppColors.textfieldlightmode,
                            child: ListTile(
                              onLongPress: () {
                                context.read<PersonalMoodBloc>().add(AddDayDetail(personalMood: value));
                                context.read<PersonalMoodBloc>().add(
                                    ShowVisibility());
                              },
                              onTap: (){
                                context.read<PersonalMoodBloc>().add(HideVisibility());
                              },
                              title: UiHelpers.Customtext(
                                  text: "${value.dateTime.day}-${value.dateTime
                                      .month}-${value.dateTime.year}",
                                  fontfamily: "bold",
                                  fontsize: 20,
                                  context: context),
                              subtitle: UiHelpers.Customtext(text: value.title,
                                  fontsize: 12,
                                  context: context),

                            ),
                          );
                        },);
                    }

                  }),
            )
          ],
        ),
      ),
    );
  }
}
