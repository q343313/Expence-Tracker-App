

import 'dart:io';

import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/signupscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../settingscreens/settingscreens.dart';

class Profilescreens extends StatefulWidget {
  const Profilescreens({super.key});

  @override
  State<Profilescreens> createState() => _ProfilescreensState();
}

class _ProfilescreensState extends State<Profilescreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Profile Screens",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
      ),
      body:  Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              SizedBox(height: 20,),
               ValueListenableBuilder(
                  valueListenable:Boxes.getprofiledata().listenable() ,
                  builder: (context,Box box,_){
                    final data = box.values.toList().cast<ProfileModel>();
                    if (data.isEmpty){
                      return UiHelpers.Customtext(text: "No Profile Found",
                          fontsize: 25,
                          fontfamily: "bold",
                          context: context);
                    }else{
                      final user = data.last;
                      return Column(

                        children: [
                        CircleAvatar(
                          backgroundImage:FileImage(File(user.image.toString())) ,
                          radius: 70,
                        ),
                          SizedBox(height: 5,),
                          UiHelpers.Customtext(text: user.username.toString(),
                              fontsize: 20,
                              fontfamily: "bold",
                              context: context),
                          UiHelpers.Customtext(text: user.email.toString(),
                              fontsize: 13,
                              fontfamily: "bold",
                              context: context),
                          SizedBox(height: 20,),
                          CustomReusableRow(),
                          SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 29.0),
                            child: Align(alignment: Alignment.topLeft,
                            child: UiHelpers.Customtext(text: "About User",
                                fontsize: 20,
                                fontfamily: "bold",
                                context: context),),
                          ),
                          CsutomBioCard(
                            userbio: user.bio.toString(),
                          ),
                          SizedBox(height: 15,),
                          CsutomBioCard(
                            userbio:"Account creation date : ${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}"
                          )



                        ],
                      );
                    }

                  }),

            ],
          ),
        ),
      ),
    );
  }
}
class CustomReusableRow extends StatelessWidget {
  const CustomReusableRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: (){
            logoutdialog(
                context,
                "Logout",
                "Logout User",
                "Are your sure to logout your account.if you logout your account next time you can create new account.",
                    (){
                  context.read<SignupBloc>().add(LogoutUser());
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Text("User Account logout Succesfully")));
                }
            );
          },
            child: CustomDesignCont(icon: Icon(Icons.logout), name: "logout")),

        InkWell(
            onTap: (){
              logoutdialog(
                  context,
                  "Delete",
                  "Delete User",
                  "Are your sure to delete your account.if you delete your account next time you can create new account.",
                      (){
                    context.read<SignupBloc>().add(LogoutUser());
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.red,
                        content: Text("User Account logout Succesfully")));
                  }
              );
            },
            child: CustomDesignCont(icon: Icon(Icons.delete), name: "delete")),
        InkWell(
            onTap: (){
              logoutdialog(
                  context,
                  "Create",
                  "Create Account",
                  "Are your sure to create your account.if you create your account next time you can create new account.",
                      (){
                    context.read<SignupBloc>().add(LogoutUser());
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
                  }
              );
            },
            child: CustomDesignCont(icon: Icon(Icons.create), name: "create new")),
      ],
    );
  }
}

class CustomDesignCont extends StatelessWidget {
   CustomDesignCont({super.key,required this.icon,required this.name});

  Icon icon;
  String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).brightness== Brightness.dark
              ? Colors.white12
              : Colors.black12,

        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            UiHelpers.Customtext(text: name,
                fontsize: 12,
                fontfamily: "bold",
                context: context)
          ],
        ),
      ),
    );
  }
}


class CsutomBioCard extends StatelessWidget {
   CsutomBioCard({super.key,required this.userbio});
  
  String userbio;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Card(
        color: Theme.of(context).brightness==Brightness.dark
        ? AppColors.textfielddarkmode
        : AppColors.textfieldlightmode,
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Wrap(
          children: [
            UiHelpers.Customtext(text: userbio,
                fontsize: 15,
                context: context),
          ],
        ),),
      ),
    );
  }
}
