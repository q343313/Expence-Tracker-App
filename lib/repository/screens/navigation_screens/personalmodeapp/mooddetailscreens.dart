

import 'dart:io';

import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../bloc/databloc/databloc.dart';
import '../../../../bloc/databloc/datastates.dart';
import '../homescreens/detailscreens/detaildailydata.dart';

class Mooddetailscreens extends StatefulWidget {
  const Mooddetailscreens({super.key});

  @override
  State<Mooddetailscreens> createState() => _MooddetailscreensState();
}

class _MooddetailscreensState extends State<Mooddetailscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Mood Detail",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            BlocBuilder<DataBloc,DataStates>(builder: (context,state){
              final user = state.personalMood;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    Container(
                      height:300,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: FileImage(File(user!.image.toString()).absolute)),
                          borderRadius: BorderRadius.circular(80)
                      ),
                    ),
                    SizedBox(height: 30,),

                    CustomDetailCard(child: Column(
                      children: [
                        CustomColumn(head: "DayTitle", detail: user.title),
                        CustomColumn(head: "DayCategry", detail: user.categry),
                        CustomColumn(head: "Detail", detail: user.description),
                        CustomColumn(head: "Percent", detail: "${user.percent.toString()}%"),
                        CustomColumn(head: "DateTime",
                            detail:"${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}" )
                      ],
                    ))
                  ],
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
