
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupstates.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/loginscreens.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SignupScreen();
  }
}

class _SignupScreen extends State<SignupScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(seconds: 3))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.scaffoldlightmode,
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [

              Container(
                height: screenSize.height * 0.35,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.scaffoldlightmode,
                      AppColors.scaffolddarkmode
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(screenSize.width * 0.25), // Responsive curve
                    bottomLeft: Radius.circular(screenSize.width * 0.25),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "Create Account",
                    style: TextStyle(
                      fontFamily: "bold",
                      fontSize: 32,
                      color: AppColors.scaffoldlightmode,
                      letterSpacing: 1.2,
                      shadows: [
                        Shadow(
                          blurRadius: 5.0,
                          color: Colors.black.withOpacity(0.3),
                          offset: Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenSize.height * 0.05), // Responsive spacing

              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.08), // Responsive padding
                child: UiHelpers.Customtextfield(
                  hinttext: "Email",
                  controller: emailcontroller,
                  context: context,
                  preffixicon: Icon(Icons.email_outlined, color: AppColors.hintlightmode),
                  textinputtype: TextInputType.emailAddress, // More appropriate type
                  func: (value) {
                    context.read<SignupBloc>().add(ChangeEmail(email: value));
                  },
                ),
              ),
              SizedBox(height: 15),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.08),
                child: BlocBuilder<SignupBloc, SignupStates>(
                  builder: (context, state) {
                    return UiHelpers.Customtextfield(
                      hinttext: "Password",
                      controller: passwordcontroller,
                      obstracttext: state.showpassword,
                      context: context,
                      preffixicon: Icon(Icons.lock_outline, color: AppColors.hintlightmode),
                      textinputtype: TextInputType.text,
                      func: (value) {
                        context.read<SignupBloc>().add(ChangePassword(password: value));
                      },
                      suffixicon: IconButton(
                        onPressed: () {
                          context.read<SignupBloc>().add(ShowPassword());
                        },
                        icon: Icon(state.showpassword ? Icons.visibility : Icons.visibility_off, color: AppColors.hintlightmode),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.05),
                child: BlocBuilder<SignupBloc, SignupStates>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        context.read<SignupBloc>().add(CheckBoxEvent());
                      },
                      borderRadius: BorderRadius.circular(10), // For better tap feedback
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Checkbox(
                              value: state.checkbox,
                              onChanged: (value) {
                                context.read<SignupBloc>().add(CheckBoxEvent());
                              },
                              activeColor: AppColors.scaffolddarkmode, // Consistent with theme
                            ),
                            Flexible( 
                              child: UiHelpers.Customtext(
                                text: "I agree to accept all the terms and conditions and all the privacy policy of this app",
                                fontsize: 12,
                                context: context,
                               
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30),

             
              BlocListener<SignupBloc, SignupStates>(
                listener: (context, state) {
                  if (state.authStates == AuthStates.success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Account Created Successfully!")));
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Profiledetails()));
                    context.read<SignupBloc>().add(AgainInitil());
                    emailcontroller.clear();
                    passwordcontroller.clear();
                  } else if (state.authStates == AuthStates.failures) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong: ${state.message ?? 'Unknown error'}")));
                    context.read<SignupBloc>().add(AgainInitil());
                  } else if (state.authStates == AuthStates.exist) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Already Exists! Please login.")));
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginscreens()));
                    context.read<SignupBloc>().add(AgainInitil());
                    emailcontroller.clear();
                    passwordcontroller.clear();
                  }
                },
                child: BlocBuilder<SignupBloc, SignupStates>(
                  builder: (context, state) {
                    return Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.08),
                  child: UiHelpers.Customwidgetbutton(
                    buttonname: "Signup",
                    callback: () {
                      if (_formkey.currentState!.validate()) {
                        if (state.checkbox == false) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please agree to the terms and conditions.")));
                        } else {
                          context.read<SignupBloc>().add(SignupUserAccount());
                        }
                      }
                    },
                    child: BlocBuilder<SignupBloc, SignupStates>(
                      builder: (context, state) {
                        switch (state.authStates) {
                          case AuthStates.initial:
                          case AuthStates.success:
                          case AuthStates.failures:
                          case AuthStates.exist:
                            return Text(
                              "Sign Up",
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "bold",
                                color: AppColors.scaffoldlightmode,
                              ),
                            );
                          case AuthStates.loading:
                            return SpinKitFadingCircle(
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.scaffoldlightmode
                                  : AppColors.scaffolddarkmode,
                              controller: _controller,
                              size: 25.0, // Adjust size
                            );
                        }
                      },
                    ),
                  ),
                );
  },
),
              ),

              SizedBox(height: 25),
              
              UiHelpers.Customtext(
                text: "OR",
                fontsize: 16, 
                fontfamily: "bold",
                context: context,
             
              ),

              SizedBox(height: 15),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {

                    },
                    child: UiHelpers.Customcircleavatar(radius: 25, img: "go1.jpg"),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {

                    },
                    child: UiHelpers.Customcircleavatar(radius: 25, img: "ph1.png"), 
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelpers.Customtext(
              text: "Already have an account?",
              fontsize: 16,
              context: context,
            ),
            SizedBox(width: 5),
            UiHelpers.Customtextbutton(
              buttonname: "Login",
              callback: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginscreens()));
              },
            ),
          ],
        ),
      ),
    );
  }
}









// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupstates.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
// import 'package:expence_tracker_app/data/authenticationdata/firebaseauthentications.dart';
// import 'package:expence_tracker_app/domain/constants/appcolors.dart';
// import 'package:expence_tracker_app/enum/enum.dart';
// import 'package:expence_tracker_app/repository/screens/authscreens/loginscreens.dart';
// import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
//
// class SignupScreen extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     return _SignupScreen();
//   }
//
// }
//
// class _SignupScreen extends State<SignupScreen>with TickerProviderStateMixin {
//   late AnimationController _controller;
//   TextEditingController emailcontroller = TextEditingController();
//   TextEditingController passwordcontroller = TextEditingController();
//
//   final _formkey = GlobalKey<FormState>();
//
//
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Center(
//           child: Form(
//             key: _formkey,
//             child: Column(
//               children: [
//                 Container(
//                   height: 350,
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     borderRadius: BorderRadius.only(
//                         bottomRight: Radius.circular(100),
//                         bottomLeft: Radius.circular(100)),
//                   ),
//                   child: Center(
//                     child: Text("Create Account",
//                       style: TextStyle(
//                           fontFamily: "bold",
//                           fontSize: 35,
//                           color: AppColors.scaffoldlightmode
//                       ),),
//                   ),
//                 ),
//                 SizedBox(height: 30,),
//
//                 UiHelpers.Customtextfield(hinttext: "Email",
//                   controller: emailcontroller,
//                   context: context,
//                   preffixicon: Icon(Icons.email, color: AppColors.hintlightmode,),
//                   textinputtype: TextInputType.text,
//                   func: (value){
//                   context.read<SignupBloc>().add(ChangeEmail(email: value));
//                   }
//                 ),
//                 SizedBox(height: 10,),
//
//                 BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
//                   return UiHelpers.Customtextfield(hinttext: "Password",
//                       controller: passwordcontroller,
//                       obstracttext: state.showpassword,
//                       context: context,
//                       preffixicon: Icon(
//                         Icons.lock, color: AppColors.hintlightmode,),
//                       textinputtype: TextInputType.text,
//                       func: (value){
//                         context.read<SignupBloc>().add(ChangePassword(password: value));
//                       },
//                     suffixicon: IconButton(onPressed: (){
//                       context.read<SignupBloc>().add(ShowPassword());
//                     }, icon: Icon(state.showpassword?Icons.visibility:Icons.visibility_off))
//                   );
//                 }),
//
//                 BlocBuilder<SignupBloc, SignupStates>(
//                   builder: (context, state) {
//                     return InkWell(
//                       onTap: (){
//                         context.read<SignupBloc>().add(CheckBoxEvent());
//                       },
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Checkbox(value: state.checkbox,
//                               onChanged: (value) {}),
//                           SizedBox(width: 5,),
//                           UiHelpers.Customtext(
//                               text: "I agree to accept all the term and condition and all \nthe ptivicy policy of this app",
//                               fontsize: 12,
//                               context: context)
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//                 SizedBox(height: 40,),
//                 BlocListener<SignupBloc,SignupStates>(
//                     listener: (context,state){
//                       if(state.authStates == AuthStates.success){
//                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Account Created Succesfully")));
//                         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Profiledetails()));
//                         context.read<SignupBloc>().add(AgainInitil());
//                         emailcontroller.clear();
//                         passwordcontroller.clear();
//                       }else if(state.authStates == AuthStates.failures){
//                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something Wrong ${state.message.toString()}")));
//                         context.read<SignupBloc>().add(AgainInitil());
//                       }else if (state.authStates == AuthStates.exist){
//                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Already Exists")));
//                         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreens()));
//                         context.read<SignupBloc>().add(AgainInitil());
//                         emailcontroller.clear();
//                         passwordcontroller.clear();
//                       }
//                 },
//                   child:BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
//                     return  UiHelpers.Customwidgetbutton(
//                         buttonname: "Signup",
//                         callback: () {
//                           if(_formkey.currentState!.validate()){
//                             if(state.checkbox == false){
//                               ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Click The Check box")));
//                             }else{
//                               context.read<SignupBloc>().add(SignupUserAccount());
//                             }
//
//                           }
//
//                         },
//                         child:BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
//                           switch(state.authStates){
//                             case AuthStates.initial:
//                               return Text("Signup",style: TextStyle(fontSize: 23,fontFamily: "bold",color: AppColors.scaffoldlightmode),);
//                             case AuthStates.loading:
//                               return SpinKitFadingCircle(
//                                 color: Theme.of(context).brightness == Brightness.dark
//                                     ? AppColors.scaffoldlightmode
//                                     : AppColors.scaffolddarkmode,
//                                 controller: _controller,
//                               );
//                             case AuthStates.success:
//                               return Text("Signup",style: TextStyle(fontSize: 23,fontFamily: "bold",color: AppColors.scaffoldlightmode),);
//                             case AuthStates.failures:
//                               return Text("Signup",style: TextStyle(fontSize: 23,fontFamily: "bold",color: AppColors.scaffoldlightmode),);
//                             case AuthStates.exist:
//                               return Text("Signup",style: TextStyle(fontSize: 23,fontFamily: "bold",color: AppColors.scaffoldlightmode),);
//                           }
//                         })
//                     );
//                   })
//
//                 ),
//
//                 SizedBox(height: 15,),
//                 UiHelpers.Customtext(text: "______OR______",
//                     fontsize: 20, fontfamily: "bold",
//                     context: context),
//
//                 SizedBox(height: 10,),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     UiHelpers.Customcircleavatar(radius: 20, img: "go1.jpg"),
//                     SizedBox(width: 5,),
//                     UiHelpers.Customcircleavatar(radius: 20, img: "ph1.png")
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//         floatingActionButton: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             UiHelpers.Customtext(text: "Already have account?",
//                 fontsize: 20,
//                 fontfamily: "bold",
//                 context: context),
//             SizedBox(width: 5,),
//             UiHelpers.Customtextbutton(buttonname: "Login",
//                 callback: () {})
//           ],
//         ),
//     );
//   }
//
// }