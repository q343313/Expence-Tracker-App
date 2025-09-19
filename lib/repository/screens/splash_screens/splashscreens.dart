
import 'dart:async';

import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/signupscreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/navigationsscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math'as math;
class Splashscreens extends StatefulWidget {
  const Splashscreens({super.key});

  @override
  State<Splashscreens> createState() => _SplashscreensState();
}

class _SplashscreensState extends State<Splashscreens>with TickerProviderStateMixin {
  
  late AnimationController _controller;
  late AnimationController _circlecontroller;
  late Animation _animation;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _circlecontroller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
    _controller = AnimationController(vsync: this,duration: Duration(seconds: 4));
    _animation  =Tween(begin: 0.0,end: 400.0).animate(_controller);
    
    _controller.addListener((){
      setState(() {
        
      });
    });
    _controller.forward();
    change_screen();
  }
  
  Timer?screentimer;
  
  change_screen(){
    screentimer  =Timer.periodic(Duration(seconds: 5),(_)=>
   Boxes.getprofiledata().isEmpty?
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupScreen()))
   :Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Navigationsscreens()))
    );
  }
  
  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    _circlecontroller.dispose();
    screentimer?.cancel();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade300,
     body: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           AnimatedBuilder(animation: _circlecontroller,
               builder: (context,Widget?child){
             return Transform.rotate(angle: _circlecontroller.value * 2.0 * math.pi,
             child: child,);
               },
           child: Container(
             child: UiHelpers.Customimage(img: "mood2.png",width: _animation.value,height: _animation.value),
           ),
           ),
           SizedBox(height: 10,),
         ],
       ),

     ),
      floatingActionButton: Text("Mood Expense Tracker",
      style: TextStyle(
        fontSize: 25,
        fontFamily: "bold",
        color: Colors.red
      ),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
