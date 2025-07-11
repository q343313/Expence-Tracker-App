














import 'dart:io';

import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart'; // Assuming this has basic UI helper functions
import 'package:expence_tracker_app/domain/constants/appcolors.dart'; // Assuming AppColors are well-defined
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/signupscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../settingscreens/settingscreens.dart';

// Import necessary dialog helper
class Profilescreens extends StatefulWidget {
  const Profilescreens({super.key});

  @override
  State<Profilescreens> createState() => _ProfilescreensState();
}

class _ProfilescreensState extends State<Profilescreens> {
  @override
  Widget build(BuildContext context) {
    // Define theme-based colors for better adaptability
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTextColor = isDarkMode ? Colors.white : Colors.black87;
    final Color secondaryTextColor = isDarkMode ? Colors.white70 : Colors.black54;
    final Color cardColor = isDarkMode ? AppColors.textfielddarkmode : AppColors.textfieldlightmode;
    final Color borderColor = isDarkMode ? Colors.white12 : Colors.grey.shade300;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile", // Simpler, more direct title
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: primaryTextColor,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent, // Make app bar transparent for cleaner look
        elevation: 0, // Remove shadow
      ),
      body: Center(
        child: SingleChildScrollView( // Use SingleChildScrollView for potential overflow
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0), // Increased padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
            children: [
              ValueListenableBuilder(
                valueListenable: Boxes.getprofiledata().listenable(),
                builder: (context, Box box, _) {
                  final data = box.values.toList().cast<ProfileModel>();
                  if (data.isEmpty) {
                    return Column(
                      children: [
                        const SizedBox(height: 50),
                        Icon(
                          Icons.person_off_outlined,
                          size: 80,
                          color: secondaryTextColor,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "No Profile Found",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: primaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.read<SignupBloc>().add(AgainInitil());
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignupScreen()));
                          },
                          icon: const Icon(Icons.person_add_alt_1),
                          label: const Text("Create New Profile"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    );
                  } else {
                    final user = data.last; // Assuming 'last' is the most recent or active profile
                    return Column(
                      children: [
                        CircleAvatar(
                          backgroundImage: FileImage(File(user.image.toString())),
                          radius: 75, // Slightly larger avatar
                          backgroundColor: Colors.grey.shade200, // Placeholder background
                        ),
                        const SizedBox(height: 15),
                        Text(
                          user.username.toString(),
                          style: TextStyle(
                            fontSize: 24, // Larger for main name
                            fontWeight: FontWeight.bold,
                            color: primaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user.email.toString(),
                          style: TextStyle(
                            fontSize: 16,
                            color: secondaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Action buttons
                        CustomActionButtonsRow(
                          primaryTextColor: primaryTextColor,
                          secondaryTextColor: secondaryTextColor,
                          borderColor: borderColor,
                          cardColor: cardColor,
                        ),
                        const SizedBox(height: 30),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "About User",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: primaryTextColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Bio Card
                        CustomInfoCard(
                          content: user.bio.toString(),
                          cardColor: cardColor,
                          primaryTextColor: primaryTextColor,
                        ),
                        const SizedBox(height: 15),
                        // Account Creation Date Card
                        CustomInfoCard(
                          content: "Account created: ${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}",
                          cardColor: cardColor,
                          primaryTextColor: primaryTextColor,
                        ),
                      ],
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row of action buttons for the profile screen.
class CustomActionButtonsRow extends StatelessWidget {
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color borderColor;
  final Color cardColor;

  const CustomActionButtonsRow({
    super.key,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.borderColor,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: ActionCard(
            icon: Icons.logout,
            name: "Logout",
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
            primaryTextColor: primaryTextColor,
            secondaryTextColor: secondaryTextColor,
            borderColor: borderColor,
            cardColor: cardColor,
          ),
        ),
        const SizedBox(width: 10), // Spacing between cards
        Expanded(
          child: ActionCard(
            icon: Icons.delete_forever, // Stronger icon for delete
            name: "Delete",
            onTap: (){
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
            primaryTextColor: primaryTextColor,
            secondaryTextColor: secondaryTextColor,
            borderColor: borderColor,
            cardColor: cardColor,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ActionCard(
            icon: Icons.add_circle_outline, // More appropriate for 'create new'
            name: "New Account",
            onTap: (){
              logoutdialog(
                  context,
                  "Create Account",
                  "Create",
                  "Are your sure to Create your account.if you Create your account next time you can create new account.",
                      (){
                    context.read<SignupBloc>().add(LogoutUser());
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.red,
                        content: Text("User Account logout Succesfully")));
                  }
              );
            },
            primaryTextColor: primaryTextColor,
            secondaryTextColor: secondaryTextColor,
            borderColor: borderColor,
            cardColor: cardColor,
          ),
        ),
      ],
    );
  }
}

/// A reusable card for displaying actions (e.g., logout, delete).
class ActionCard extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color borderColor;
  final Color cardColor;

  const ActionCard({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.borderColor,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Card(
        color: cardColor,
        elevation: 0, // No shadow for a flat, modern look
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: borderColor, width: 1), // Subtle border
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 8.0), // Consistent padding
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 30, // Slightly larger icons
                color: primaryTextColor,
              ),
              const SizedBox(height: 8), // Spacing between icon and text
              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14, // Slightly larger font for readability
                  fontWeight: FontWeight.w600, // Medium bold
                  color: primaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A reusable card for displaying general information.
class CustomInfoCard extends StatelessWidget {
  final String content;
  final Color cardColor;
  final Color primaryTextColor;

  const CustomInfoCard({
    super.key,
    required this.content,
    required this.cardColor,
    required this.primaryTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      elevation: 0, // No shadow for a flat design
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 0), // Remove horizontal margin from parent for full width
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), // Generous padding
        child: Align( // Align text to start
          alignment: Alignment.topLeft,
          child: Text(
            content,
            style: TextStyle(
              fontSize: 16,
              height: 1.4, // Improved line height for readability
              color: primaryTextColor,
            ),
          ),
        ),
      ),
    );
  }
}









//
//
// import 'dart:io';
//
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
// import 'package:expence_tracker_app/boxes/boxes.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
// import 'package:expence_tracker_app/domain/constants/appcolors.dart';
// import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
// import 'package:expence_tracker_app/repository/screens/authscreens/signupscreens.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive_flutter/hive_flutter.dart';
//
// import '../settingscreens/settingscreens.dart';
//
// class Profilescreens extends StatefulWidget {
//   const Profilescreens({super.key});
//
//   @override
//   State<Profilescreens> createState() => _ProfilescreensState();
// }
//
// class _ProfilescreensState extends State<Profilescreens> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: UiHelpers.Customtext(text: "Profile Screens",
//             fontsize: 20,
//             fontfamily: "bold",
//             context: context),
//         centerTitle: true,
//       ),
//       body:  Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Column(
//             children: [
//               SizedBox(height: 20,),
//                ValueListenableBuilder(
//                   valueListenable:Boxes.getprofiledata().listenable() ,
//                   builder: (context,Box box,_){
//                     final data = box.values.toList().cast<ProfileModel>();
//                     if (data.isEmpty){
//                       return UiHelpers.Customtext(text: "No Profile Found",
//                           fontsize: 25,
//                           fontfamily: "bold",
//                           context: context);
//                     }else{
//                       final user = data.last;
//                       return Column(
//
//                         children: [
//                         CircleAvatar(
//                           backgroundImage:FileImage(File(user.image.toString())) ,
//                           radius: 70,
//                         ),
//                           SizedBox(height: 5,),
//                           UiHelpers.Customtext(text: user.username.toString(),
//                               fontsize: 20,
//                               fontfamily: "bold",
//                               context: context),
//                           UiHelpers.Customtext(text: user.email.toString(),
//                               fontsize: 13,
//                               fontfamily: "bold",
//                               context: context),
//                           SizedBox(height: 20,),
//                           CustomReusableRow(),
//                           SizedBox(height: 20,),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 29.0),
//                             child: Align(alignment: Alignment.topLeft,
//                             child: UiHelpers.Customtext(text: "About User",
//                                 fontsize: 20,
//                                 fontfamily: "bold",
//                                 context: context),),
//                           ),
//                           CsutomBioCard(
//                             userbio: user.bio.toString(),
//                           ),
//                           SizedBox(height: 15,),
//                           CsutomBioCard(
//                             userbio:"Account creation date : ${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}"
//                           )
//
//
//
//                         ],
//                       );
//                     }
//
//                   }),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// class CustomReusableRow extends StatelessWidget {
//   const CustomReusableRow({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         InkWell(
//           onTap: (){
//             logoutdialog(
//                 context,
//                 "Logout",
//                 "Logout User",
//                 "Are your sure to logout your account.if you logout your account next time you can create new account.",
//                     (){
//                   context.read<SignupBloc>().add(LogoutUser());
//                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                       backgroundColor: Colors.red,
//                       content: Text("User Account logout Succesfully")));
//                 }
//             );
//           },
//             child: CustomDesignCont(icon: Icon(Icons.logout), name: "logout")),
//
//         InkWell(
//             onTap: (){
//               logoutdialog(
//                   context,
//                   "Delete",
//                   "Delete User",
//                   "Are your sure to delete your account.if you delete your account next time you can create new account.",
//                       (){
//                     context.read<SignupBloc>().add(LogoutUser());
//                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                         backgroundColor: Colors.red,
//                         content: Text("User Account logout Succesfully")));
//                   }
//               );
//             },
//             child: CustomDesignCont(icon: Icon(Icons.delete), name: "delete")),
//         InkWell(
//             onTap: (){
//               logoutdialog(
//                   context,
//                   "Create",
//                   "Create Account",
//                   "Are your sure to create your account.if you create your account next time you can create new account.",
//                       (){
//                     context.read<SignupBloc>().add(LogoutUser());
//                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
//                   }
//               );
//             },
//             child: CustomDesignCont(icon: Icon(Icons.create), name: "create new")),
//       ],
//     );
//   }
// }
//
// class CustomDesignCont extends StatelessWidget {
//    CustomDesignCont({super.key,required this.icon,required this.name});
//
//   Icon icon;
//   String name;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: Theme.of(context).brightness== Brightness.dark
//               ? Colors.white12
//               : Colors.black12,
//
//         ),
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(18.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             icon,
//             UiHelpers.Customtext(text: name,
//                 fontsize: 12,
//                 fontfamily: "bold",
//                 context: context)
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// class CsutomBioCard extends StatelessWidget {
//    CsutomBioCard({super.key,required this.userbio});
//
//   String userbio;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0),
//       child: Card(
//         color: Theme.of(context).brightness==Brightness.dark
//         ? AppColors.textfielddarkmode
//         : AppColors.textfieldlightmode,
//         child: Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Wrap(
//           children: [
//             UiHelpers.Customtext(text: userbio,
//                 fontsize: 15,
//                 context: context),
//           ],
//         ),),
//       ),
//     );
//   }
// }
