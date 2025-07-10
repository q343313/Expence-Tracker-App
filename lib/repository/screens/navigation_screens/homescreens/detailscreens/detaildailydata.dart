

import 'dart:io';

import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
import 'package:expence_tracker_app/bloc/databloc/datastates.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../profilescreens/profilescreens.dart';


class Detaildailydata extends StatefulWidget {
  const Detaildailydata({super.key});

  @override
  State<Detaildailydata> createState() => _DetaildailydataState();
}

class _DetaildailydataState extends State<Detaildailydata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Detail Daily data",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            BlocBuilder<DataBloc,DataStates>(builder: (context,state){
              final user = state.data;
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
                        CustomColumn(head: "ProductName", detail: user.title),
                        CustomColumn(head: "Detail", detail: user.description),
                        CustomColumn(head: "Price", detail: user.price.toString()),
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


class CustomDetailCard extends StatelessWidget {
   CustomDetailCard({super.key,required this.child});

  Widget child;


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      color: Theme.of(context).brightness == Brightness.dark
      ? AppColors.textfielddarkmode
      : AppColors.textfieldlightmode,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child:child
      ),
    );
  }
}


class CustomColumn extends StatelessWidget {
   CustomColumn({super.key,required this.head,required this.detail});

  String head;
  String detail;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UiHelpers.Customtext(text:  head,
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        UiHelpers.Customtext(text: detail,
            fontsize: 14,
            context: context),
        Divider(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.scaffoldlightmode
              : AppColors.scaffolddarkmode,
        ),
      ],
    );
  }
}
