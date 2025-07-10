
import 'dart:io';

import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imageevent.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagesbloc.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagestates.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/navigationsscreens.dart';

import 'package:expence_tracker_app/utils/imageutiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Profiledetails extends StatefulWidget {
  const Profiledetails({super.key});

  @override
  State<Profiledetails> createState() => _ProfiledetailsState();
}

class _ProfiledetailsState extends State<Profiledetails> {
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController biocontroller = TextEditingController();
  late ImageBloc _imageBloc;

  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _imageBloc = ImageBloc(ImageUtiles());
  }

  @override
  void dispose() {
    usernamecontroller.dispose();
    biocontroller.dispose();
    _imageBloc.close(); // Close the BLoC to prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final Size screenSize = MediaQuery.of(context).size;

    return BlocProvider(
      create: (context) => _imageBloc,
      child: Scaffold(
        backgroundColor: AppColors.scaffoldlightmode,
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          elevation: 0,
          title: Text(
            "Profile Details",
            style: TextStyle(
              fontFamily: "bold",
              fontSize: 24,
              color: AppColors.scaffoldlightmode,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(screenSize.width * 0.06), // Responsive padding
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: screenSize.height * 0.02),

                BlocBuilder<ImageBloc, ImageStates>(builder: (context, state) {
                  if (state.image != null && state.image!.path.isNotEmpty) {
                    context.read<SignupBloc>().add(AddProfileImage(image: state.image!.path.toString()));
                  }

                  return Center(
                    child: Stack(
                      children: [
                        InkWell(
                          onTap: () {
                            showImagePickerDialog(
                              context,
                                  () {
                                context.read<ImageBloc>().add(GalleryCapture());
                              },
                                  () {
                                context.read<ImageBloc>().add(CameraCapture());
                              },
                                  () {
                                context.read<ImageBloc>().add(DeleteImage());
                              },
                            );
                          },
                          child: CircleAvatar(
                            radius: screenSize.width * 0.20, // Responsive radius
                            backgroundColor: AppColors.scaffolddarkmode.withOpacity(0.1),
                            backgroundImage: state.image != null && state.image!.path.isNotEmpty
                                ? FileImage(File(state.image!.path))
                                : null,
                            child: state.image == null || state.image!.path.isEmpty
                                ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.person_outline, size: screenSize.width * 0.15, color: AppColors.hintlightmode),
                                Text(
                                  "Add Photo",
                                  style: TextStyle(fontSize: 12, color: AppColors.hintlightmode),
                                ),
                              ],
                            )
                                : null,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              showImagePickerDialog(
                                context,
                                    () {
                                  context.read<ImageBloc>().add(GalleryCapture());
                                },
                                    () {
                                  context.read<ImageBloc>().add(CameraCapture());
                                },
                                    () {
                                  context.read<ImageBloc>().add(DeleteImage());
                                },
                              );
                            },
                            child: CircleAvatar(
                              radius: screenSize.width * 0.05, // Smaller, responsive icon
                              backgroundColor: AppColors.scaffolddarkmode, // Accent color for the button
                              child: Icon(Icons.camera_alt, color: AppColors.scaffoldlightmode, size: screenSize.width * 0.035),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: screenSize.height * 0.05),

                UiHelpers.Customtextfield(
                  hinttext: "Username",
                  controller: usernamecontroller,
                  context: context,
                  preffixicon: Icon(CupertinoIcons.person_alt, color: AppColors.hintlightmode),
                  textinputtype: TextInputType.text,
                  func: (value){
                    context.read<SignupBloc>().add(ChangeUserName(username: value));
                  }
                ),

                SizedBox(height: 20),

                UiHelpers.Customtextfield(
                  hinttext: "User Bio (Optional)",
                  height: screenSize.height * 0.15,
                  controller: biocontroller,
                  context: context,
                  preffixicon: Icon(CupertinoIcons.profile_circled, color: AppColors.hintlightmode),
                  textinputtype: TextInputType.multiline,
                  func: (value){
                    context.read<SignupBloc>().add(ChangeBio(bio: value));
                  }
                ),
              ],
            ),
          ),
        ),

        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(screenSize.width * 0.06), // Consistent padding
          child: BlocBuilder<ImageBloc, ImageStates>(
            builder: (context, state) {
              return UiHelpers.Customwidgetbutton(
                buttonname: "Save Profile",
                callback: () {
                  if (_formkey.currentState!.validate()) {
                    if (state.image == null || state.image!.path.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please add a profile image."),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      context.read<SignupBloc>().add(DataSaveInHive());
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Navigationsscreens()),
                      );
                      context.read<ImageBloc>().add(DeleteImage());
                    }
                  }
                },
                child: Text(
                  "Save Profile",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "bold",
                    color: AppColors.scaffoldlightmode,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

}

Future<void> showImagePickerDialog(
    BuildContext context, VoidCallback galleryCallback, VoidCallback cameraCallback, VoidCallback deleteCallback) {
  return showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.scaffolddarkmode
              : AppColors.scaffoldlightmode,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Make column take minimum space
          children: [
            Text(
              "Choose Profile Picture",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.scaffoldlightmode
                    : AppColors.scaffolddarkmode,
              ),
            ),
            const SizedBox(height: 15),
            CustomListTile(
              callback: () {
                galleryCallback();
                Navigator.pop(context);
              },
              title: "From Library",
              icon: Icon(Icons.photo_library_outlined, color: AppColors.scaffolddarkmode),
            ),
            CustomListTile(
              callback: () {
                cameraCallback();
                Navigator.pop(context);
              },
              title: "From Camera",
              icon: Icon(Icons.camera_alt_outlined, color: AppColors.scaffolddarkmode),
            ),
            CustomListTile(
              callback: () {
                deleteCallback();
                Navigator.pop(context);
              },
              title: "Remove Photo",
              icon: Icon(Icons.delete_outline, color: Colors.red),
            ),
            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}


class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.callback,
    required this.title,
    required this.icon,
  });

  final String title;
  final Icon icon;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: callback,
      leading: icon,
      title: UiHelpers.Customtext(
        text: title,
        fontsize: 16,
        fontfamily: "regular",
        context: context,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Added padding
    );
  }
}













//
// import 'dart:io';
//
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupbloc.dart';
// import 'package:expence_tracker_app/bloc/authbloc/signupbloc/signupevent.dart';
// import 'package:expence_tracker_app/bloc/imagepickerbloc/imageevent.dart';
// import 'package:expence_tracker_app/bloc/imagepickerbloc/imagesbloc.dart';
// import 'package:expence_tracker_app/bloc/imagepickerbloc/imagestates.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
// import 'package:expence_tracker_app/domain/constants/appcolors.dart';
// import 'package:expence_tracker_app/repository/screens/homescreens/homescreens.dart';
// import 'package:expence_tracker_app/utils/imageutiles.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// class Profiledetails extends StatefulWidget {
//   const Profiledetails({super.key});
//
//   @override
//   State<Profiledetails> createState() => _ProfiledetailsState();
// }
//
// class _ProfiledetailsState extends State<Profiledetails> {
//   TextEditingController usernamecontroller = TextEditingController();
//   TextEditingController biocontroller = TextEditingController();
//   late ImageBloc _imageBloc;
//
//   final _formkey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _imageBloc = ImageBloc(ImageUtiles());
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//   create: (context) => _imageBloc,
//   child: Scaffold(
//       body: Center(
//         child: Form(
//           key: _formkey,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               UiHelpers.Customtext(text: "Add Profile Detail",
//                   fontsize: 29,
//                   fontfamily: "bold",
//                   context: context),
//               SizedBox(height: 20,),
//               BlocBuilder<ImageBloc,ImageStates>(builder: (context,state){
//                 if(state.image != null && state.image!.path.isNotEmpty){
//                   context.read<SignupBloc>().add(AddProfileImage(image: state.image!.path.toString()));
//                 }
//                 return InkWell(
//                   onTap: (){
//                     imagedialog(
//                         (){
//                           context.read<ImageBloc>().add(GalleryCapture());
//                         },
//                         (){
//                           context.read<ImageBloc>().add(CameraCapture());
//                         },
//                         (){
//                           context.read<ImageBloc>().add(DeleteImage());
//                         }
//                     );
//                   },
//                 child: state.image == null || state.image!.path.isEmpty
//                   ? CustomCont()
//                   :CustomImages(
//                     image:DecorationImage(image: FileImage(File(state.image!.path.toString()),),fit: BoxFit.cover) ),
//                 );
//               }),
//               SizedBox(height: 20,),
//               UiHelpers.Customtextfield(hinttext: "UserName",
//                   controller: usernamecontroller,
//                   context: context,
//                   preffixicon: Icon(CupertinoIcons.person_alt),
//                   textinputtype: TextInputType.text),
//
//               SizedBox(height: 10,),
//               UiHelpers.Customtextfield(hinttext: "User Bio",
//                   height: 100,
//                   controller: biocontroller,
//                   context: context,
//                   preffixicon: Icon(CupertinoIcons.profile_circled),
//                   textinputtype: TextInputType.text)
//
//             ],
//           ),
//         ),
//       ),
//     floatingActionButton:BlocBuilder<ImageBloc,ImageStates>(builder: (context,state){
//       return  UiHelpers.CustomButton(buttonname: "Add Data",
//           callback: (){
//           if(_formkey.currentState!.validate()){
//             if(state.image == null && state.image!.path.isEmpty){
//               ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Add Profile Images")));
//             }else{
//               context.read<SignupBloc>().add(DataSaveInHive());
//               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreens()));
//             }
//           }
//           });
//     }),
//     floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     ),
// );
//   }
//
//   Future<void>imagedialog(VoidCallback gallerycallback,VoidCallback cameracallback,VoidCallback deletecallback){
//     return showModalBottomSheet(context: context,
//         builder: (context){
//           return  Container(
//             color: Theme.of(context).brightness == Brightness.dark
//             ? AppColors.scaffolddarkmode
//             : AppColors.scaffoldlightmode,
//                 height: 180,
//                 child: Column(
//                   children: [
//                     Customlisttile(callback: (){
//                       gallerycallback();
//                       Navigator.pop(context);
//                     },
//                         title: "From Library",
//                         icon: Icon(Icons.library_add)),
//                     Customlisttile(callback: (){
//                       cameracallback();
//                       Navigator.pop(context);
//                     },
//                         title: "From Camera",
//                         icon: Icon(Icons.camera_alt_outlined)),
//                     Customlisttile(callback: (){
//                       deletecallback();
//                       Navigator.pop(context);
//                     },
//                         title: "Delete",
//                         icon: Icon(Icons.delete))
//                   ],
//                 ),
//               );
//             },
//           );
//   }
// }
//
// class CustomCont extends StatelessWidget {
//   const CustomCont({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 250,
//       height: 150,
//       decoration: BoxDecoration(
//         color: Theme.of(context).brightness == Brightness.dark
//         ? AppColors.scaffolddarkmode
//         : AppColors.scaffoldlightmode,
//         shape: BoxShape.circle,
//         border: Border.all(
//           color: Theme.of(context).brightness == Brightness.dark
//               ? AppColors.scaffoldlightmode
//               : AppColors.scaffolddarkmode
//         ),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.camera_alt_outlined),
//           UiHelpers.Customtext(text: "Add profile image",
//               fontsize: 12,
//               context: context),
//         ],
//       ),
//     );
//   }
// }
//
// class CustomImages extends StatelessWidget {
//    CustomImages({super.key,required this.image});
//   DecorationImage image;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 250,
//       height: 150,
//       decoration: BoxDecoration(
//         image: image,
//         color: Theme.of(context).brightness == Brightness.dark
//             ? AppColors.scaffolddarkmode
//             : AppColors.scaffoldlightmode,
//         shape: BoxShape.circle,
//         border: Border.all(
//             color: Theme.of(context).brightness == Brightness.dark
//                 ? AppColors.scaffoldlightmode
//                 : AppColors.scaffolddarkmode
//         ),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.camera_alt_outlined),
//         ],
//       ),
//     );
//   }
//
// }
//
//
// class Customlisttile extends StatelessWidget {
//    Customlisttile({super.key,required this.callback,required this.title,required this.icon});
//
//   String title;
//   Icon icon;
//   VoidCallback callback;
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       onTap: (){callback();},
//       leading: icon,
//       title: UiHelpers.Customtext(text: title,
//           fontsize: 20,
//           fontfamily: "bold",
//           context: context),
//     );
//   }
// }
//
//
