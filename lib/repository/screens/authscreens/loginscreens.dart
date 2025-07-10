

import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/authbloc/signupbloc/signupbloc.dart';
import '../../../bloc/authbloc/signupbloc/signupevent.dart';
import '../../../bloc/authbloc/signupbloc/signupstates.dart';
import '../../../customwidgets/uihelpers.dart';
import '../../../domain/constants/appcolors.dart';
import '../../../enum/enum.dart';

class Loginscreens extends StatefulWidget {
  const Loginscreens({super.key});

  @override
  State<Loginscreens> createState() => _LoginscreensState();
}

class _LoginscreensState extends State<Loginscreens> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller   =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Container(
              height: 350,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(100),
                    bottomLeft: Radius.circular(100)),
              ),
              child: Center(
                child: Text("WelCome Back",
                  style: TextStyle(
                      fontFamily: "bold",
                      fontSize: 35,
                      color: AppColors.scaffoldlightmode
                  ),),
              ),
            ),
            SizedBox(height: 30,),

            UiHelpers.Customtextfield(hinttext: "Email",
                controller: emailcontroller,
                context: context,
                preffixicon: Icon(Icons.email, color: AppColors.hintlightmode,),
                textinputtype: TextInputType.text,
                func: (value){
                  context.read<SignupBloc>().add(ChangeEmail(email: value));
                }
            ),
            SizedBox(height: 10,),

            BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
              return UiHelpers.Customtextfield(hinttext: "Password",
                  controller: passwordcontroller,
                  obstracttext: state.showpassword,
                  context: context,
                  preffixicon: Icon(
                    Icons.lock, color: AppColors.hintlightmode,),
                  textinputtype: TextInputType.text,
                  func: (value){
                    context.read<SignupBloc>().add(ChangePassword(password: value));
                  },
                  suffixicon: IconButton(onPressed: (){
                    context.read<SignupBloc>().add(ShowPassword());
                  }, icon: Icon(state.showpassword?Icons.visibility:Icons.visibility_off))
              );
            }),

            SizedBox(height: 40,),
            BlocListener<SignupBloc,SignupStates>(
              listener: (context,state){
                if(state.authStates == AuthStates.success){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("lOGIN  Created Succesfully")));
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Profiledetails()));
                  context.read<SignupBloc>().add(AgainInitil());
                  emailcontroller.clear();
                  passwordcontroller.clear();
                }else if(state.authStates == AuthStates.failures){

                }else if (state.authStates == AuthStates.exist){

                }
              },
              child:UiHelpers.Customwidgetbutton(
                  buttonname: "Signup",
                  callback: () {},
                  child: Text("lOGIN")),
            ),

            SizedBox(height: 15,),
            UiHelpers.Customtext(text: "______OR______",
                fontsize: 20, fontfamily: "bold",
                context: context),

            SizedBox(height: 10,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelpers.Customcircleavatar(radius: 20, img: "go1.jpg"),
                SizedBox(width: 5,),
                UiHelpers.Customcircleavatar(radius: 20, img: "ph1.png")
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UiHelpers.Customtext(text: "Don't have account?",
              fontsize: 20,
              fontfamily: "bold",
              context: context),
          SizedBox(width: 5,),
          UiHelpers.Customtextbutton(buttonname: "Signup",
              callback: () {})
        ],
      ),
    );
  }
}
