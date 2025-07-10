

import 'dart:io';

import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/profilescreens/profilescreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../bloc/authbloc/signupbloc/signupbloc.dart';
import '../../../../bloc/authbloc/signupbloc/signupevent.dart';
import '../settingscreens/settingscreens.dart';


class Drawerscreens extends StatefulWidget {
  const Drawerscreens({super.key});

  @override
  State<Drawerscreens> createState() => _DrawerscreensState();
}

class _DrawerscreensState extends State<Drawerscreens> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor:Theme.of(context).brightness == Brightness.dark
          ? AppColors.scaffolddarkmode
          : AppColors.textfieldlightmode ,
      child: ListView(
        children: [
          ValueListenableBuilder(valueListenable: Boxes.getprofiledata().listenable(),
              builder: (context,Box box,_){
            final data = box.values.toList().cast<ProfileModel>();
            final user = data.last;
            return Column(
              children: [
              CircleAvatar(
                backgroundImage:FileImage(File(user.image.toString())) ,
              radius: 70,),
              UiHelpers.Customtext(text: user.username,
                  fontsize: 20,
                  fontfamily: "bold",
                  context: context),
                UiHelpers.Customtext(text: user.email,
                    fontsize: 13,
                    fontfamily: "bold",
                    context: context),
                Divider(color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.scaffoldlightmode
                  : AppColors.scaffoldlightmode,)

              ],
            );
              }),
          SizedBox(height: 20,),
          Customrowtile(
            icon: Icon(Icons.paid),
            title: "Premium",
            callback: (){},
          ),
          Customrowtile(
            icon: Icon(Icons.color_lens_outlined),
            title: "Toggle Theme",
            callback: (){
              BlocProvider.of<ThemeCubit>(context).toggletheme();
            },
          ),
          Customrowtile(
            icon: Icon(Icons.light),
            title: "Light Theme",
            callback: (){
              BlocProvider.of<ThemeCubit>(context).onlylighttheme();
            },
          ),
          Customrowtile(
            icon: Icon(Icons.dark_mode),
            title: "Dark Theme",
            callback: (){
              BlocProvider.of<ThemeCubit>(context).onlydarktheme();
            },
          ),
          Customrowtile(
            icon: Icon(CupertinoIcons.settings),
            title: "Setting",
            callback: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Settingscreens()));
            },
          ),
          Customrowtile(
            icon: Icon(Icons.person),
            title: "profile",
            callback: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Profilescreens()));
            },
          ),
          Customrowtile(
            icon: Icon(Icons.delete),
            title: "Delete Account",
            callback: (){
              logoutdialog(
                  context,
                  "Delete",
                  "Delete User",
                  "Are your sure to Delete your account.if you Delete your account next time you can create new account.",
                      (){
                    context.read<SignupBloc>().add(LogoutUser());
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.red,
                        content: Text("User Account logout Succesfully")));
                  }
              );
            },
          ),
          Customrowtile(
            icon: Icon(Icons.logout),
            title: "Logout Account",
            callback: (){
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
          ),
          Customrowtile(
            icon: Icon(Icons.create_new_folder),
            title: "Create Account",
            callback: (){
              logoutdialog(
                  context,
                  "Create",
                  "Create User",
                  "Are your sure to Create your account.if you logout your account next time you can create new account.",
                      (){
                    context.read<SignupBloc>().add(LogoutUser());
                  }
              );
            },
          ),

        ],
      ),
    );
  }
}
