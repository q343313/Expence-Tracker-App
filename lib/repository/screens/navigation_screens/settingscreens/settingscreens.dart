
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/signupscreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/settingscreens/alldailydates.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/settingscreens/mooddays.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../../../notification/shownotifications.dart';

class Settingscreens extends StatefulWidget {
  const Settingscreens({super.key});

  @override
  State<Settingscreens> createState() => _SettingscreensState();
}

class _SettingscreensState extends State<Settingscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Setting Screens",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
        actions: [
          IconButton(onPressed: ()async{
            await showNotification(
              title: "Good Morning",
              body: "Write Your All Days Expence in app",
              payload: {
                "navigate":"true"
              },
                actionbutton: [
                  NotificationActionButton(
                      key: "second",
                      label: "second Page",
                      actionType: ActionType.SilentAction,
                      color: Colors.deepPurple
                  ),
                ]
              // notificationlayout: NotificationLayout.MediaPlayer
              // notificationlayout: NotificationLayout.BigPicture,
              // bigpicture: "https://e7.pngegg.com/pngimages/1016/325/png-clipart-recycle-bin-recycle-bin-thumbnail.png"
            );
          }, icon: Icon(Icons.notification_add))
        ],
      ),
      body: Center(
        child: ListView(
          children: [

            SizedBox(height: 20,),

            CustomCard(title: "Personal Mood setting",
                child: Column(
                  children: [
                    Customrowtile(callback: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Mooddays()));
                    }, title: "Days dates", icon: Icon(Icons.all_inbox)),
                    Customrowtile(callback: (){
                      logoutdialog(
                        context,
                          "Delete",
                          "Clear mood data",
                          "Are you sure to delete all dates moods data",
                          (){
                        Boxes.getpersonalmoodedata().clear();
                          });
                    }, title: "Clear data", icon: Icon(Icons.delete_forever)),

                  ],
                )),

            SizedBox(height: 20,),
            CustomCard(title: "Daily Data Setting",
                child: Column(
                  children: [
                    Customrowtile(callback: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Alldailydates()));
                    }, title: "All Days Date", icon: Icon(Icons.all_inbox)),
                    Customrowtile(callback: (){
                      logoutdialog(
                        context,
                          "Delete",
                          "Clear daily data",
                          "Are you sure to delete all dates daily data",
                              (){
                            Boxes.getdailydata().clear();
                          });
                    }, title: "Delete data", icon: Icon(Icons.delete_forever)),

                  ],
                )),
            SizedBox(height: 20,),
            CustomCard(title: "System setting",
                child: Column(
                  children: [
                    Customrowtile(callback: (){
                      BlocProvider.of<ThemeCubit>(context).toggletheme();
                    }, title: "Theme Setting", icon: Icon(Icons.dark_mode_outlined)),
                    Customrowtile(callback: (){
                      BlocProvider.of<ThemeCubit>(context).onlylighttheme();
                    }, title: "Only Light", icon: Icon(Icons.light)),
                    Customrowtile(callback: (){
                      BlocProvider.of<ThemeCubit>(context).onlydarktheme();
                    }, title: "Only dark", icon: Icon(Icons.dark_mode)),

                  ],
                )),
            SizedBox(height: 20,),
            CustomCard(title: "Account Setting",
                child: Column(
                  children: [
                    Customrowtile(callback: (){}, title: "Account Setting", icon: Icon(Icons.settings)),
                    Customrowtile(callback: (){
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
                    }, title: "Delete Account", icon: Icon(Icons.delete)),
                    Customrowtile(callback: (){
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
                    }, title: "Logout", icon: Icon(Icons.logout_rounded)),
                    Customrowtile(callback: (){
                      logoutdialog(
                        context,
                          "Create",
                        "Create New Account",
                          "Are your sure to Create New account.if you create new account the old account deleted automatially.",
                          (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
                          }
                      );
                    }, title: "Create New Account", icon: Icon(Icons.account_circle_rounded)),

                  ],
                ))
          ],
        ),
      ),
    );
  }



}

Future<void>logoutdialog(BuildContext context, String buttonname,String title,String text,VoidCallback callback){
  return showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          backgroundColor: Theme.of(context).brightness == Brightness.light
              ? AppColors.scaffoldlightmode
              : AppColors.scaffolddarkmode,
          title: UiHelpers.Customtext(text: title,
              fontsize: 20,
              fontfamily: "bold",
              context: context),
          content: UiHelpers.Customtext(text: text,
              fontsize: 12,
              context: context),
          actions: [
            UiHelpers.Customtextbutton(
                buttonname: "Cancel",
                fontsize: 16,
                callback: (){
                  Navigator.pop(context);
                }),
            TextButton(onPressed: (){
              context.read<SignupBloc>().add(AgainInitil());
              Navigator.pop(context);
              callback();

            }, child: Text(buttonname,
              style: TextStyle(
                  fontFamily: "bold",
                  color: Colors.red,
                  fontSize: 16
              ),))
          ],
        );
      });
}

class CustomCard extends StatelessWidget {
   CustomCard({super.key,required this.title,required this.child});

  Widget child;
  String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 28.0),
          child: Align(alignment: Alignment.topLeft,
          child: UiHelpers.Customtext(text: title,
              fontsize: 20,
              fontfamily: "bold",
              context: context),),
        ),
        SizedBox(height: 10,),
        Card(
          elevation: 10,
          color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.scaffolddarkmode
          : AppColors.scaffoldlightmode,
          child: child,

        ),
      ],
    );
  }
}

class Customrowtile extends StatelessWidget {
   Customrowtile({super.key,required this.title,required this.icon,required this.callback});

  String title;
  Icon icon;
VoidCallback callback;
  @override
  Widget build(BuildContext context) {
    return Card(
      color:Theme.of(context).brightness == Brightness.dark
          ? AppColors.textfielddarkmode
          : AppColors.scaffoldlightmode ,
      child: ListTile(
        onTap: (){callback();},
        leading: icon,
        title: UiHelpers.Customtext(text: title,
            fontsize: 16,
            fontfamily: "bold",
            context: context),
        trailing: Icon(Icons.keyboard_arrow_right),
      ),
    );
  }
}


