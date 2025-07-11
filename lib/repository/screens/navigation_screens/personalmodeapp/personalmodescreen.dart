


import 'dart:io';

import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
import 'package:expence_tracker_app/bloc/databloc/dataevent.dart';
import 'package:expence_tracker_app/bloc/editpersobloc/editpersonmoodevent.dart';
import 'package:expence_tracker_app/bloc/editpersobloc/editpersonmoodstates.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imageevent.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagesbloc.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagestates.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodbloc.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodevent.dart';
import 'package:expence_tracker_app/bloc/personalmoodbloc/personalmoodstates.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/enum/enum.dart';
import 'package:expence_tracker_app/models/hivemodel/personalmood/personalmood.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/addscreens/addscreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/homescreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/personalmodeapp/mooddetailscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../bloc/editpersobloc/editpersonbloc.dart';
import '../../../../customwidgets/custom.dart';

class Personalmodescreen extends StatefulWidget {
  const Personalmodescreen({super.key});

  @override
  State<Personalmodescreen> createState() => _PersonalmodescreenState();
}

class _PersonalmodescreenState extends State<Personalmodescreen>with TickerProviderStateMixin {
  late AnimationController _controller;
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descriptioncontroller = TextEditingController();
  TextEditingController persentcontroller = TextEditingController();
TextEditingController searchcontroller  =TextEditingController();
  final _formkey = GlobalKey<FormState>();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();

  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Personal Mood App",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
        actions: [
          BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(builder: (context,state){
            return Visibility
              (visible: state.visibility,
                child: IconButton(
                    onPressed: () {
                      if (state.personalMood != null) {
                        context.read<PersonalMoodBloc>().add(DeletePersonalUser(mood: state.personalMood!));
                        context.read<PersonalMoodBloc>().add(HideVisibility());
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Please long press to select an item first!"))
                        );
                      }
                    },

                    icon:Icon(Icons.delete,color: Colors.red,)));
          }),
          SizedBox(width: 10,),
          BlocBuilder<Editpersonbloc, Editpersonmoodstates>(
              builder: (context, states) {
                return BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(
                    builder: (context,state){
                      return Visibility(
                          visible: state.visibility,
                          child: IconButton(
                              onPressed: (){
                                editpersondata(states.personalMood!); // ⛔ Likely null here!
                                context.read<PersonalMoodBloc>().add(HideVisibility());
                              },
                              icon: Icon(Icons.edit)
                          )
                      );
                    }
                );
              }
          ),

          SizedBox(width: 10,)
        ],
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 10,),

            UiHelpers.Customtextfield(hinttext: "Search",
                controller: searchcontroller,
                width: 380,
                context: context,
                preffixicon: Icon(CupertinoIcons.search),
                textinputtype: TextInputType.text
            ),
            SizedBox(height: 20,),

            Expanded(
              child: ValueListenableBuilder(
                  valueListenable: Boxes.getpersonalmoodedata().listenable(),
                  builder: (context,Box box,_){
                    final data = box.values.toList().cast<PersonalMood>();
                    final personalMoodBloc = context.watch<PersonalMoodBloc>().state;
                    if(data.isEmpty){
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            UiHelpers.Customimage(img: "mood.png",width: 200,height: 200),
                            UiHelpers.Customtext(text: "Add Your Daily",
                                fontsize: 15,
                                fontfamily: "bold",
                                context: context),
                            UiHelpers.Customtext(text: " Mood Data",
                                fontsize: 15,
                                fontfamily: "bold",
                                context: context)
                          ],
                        )
                      );
                    }else{
                      return  ListView.builder(itemCount: data.length,
                        itemBuilder: (context,index){
                          final user  = data[index];
                          final isSelected = personalMoodBloc.personalMood?.key == user.key;
                          return BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
                            builder: (context, state) {
                              return CustomMoodCard(
                              datetime:"${user.dateTime.day}/${user.dateTime.month}/${user.dateTime.year}",
                            imagepath: user.image,
                            title: user.title,
                            subtitle: user.categry,
                            percent: user.percent,
                            ontap: (){

                                context.read<PersonalMoodBloc>().add(HideVisibility());
                                context.read<DataBloc>().add(AddMoodData(personalMood: user));
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mooddetailscreens()));

                            },
                            longpress: (){
                                context.read<Editpersonbloc>().add(EditAddDayDetail(personalMood: user));
                              context.read<PersonalMoodBloc>().add(AddDayDetail(personalMood: user));
                                context.read<PersonalMoodBloc>().add(ShowVisibility());

                            },isSelected: isSelected,
                          );
  },
);
                        },);
                    }

                  }),
            )

          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        heroTag:'unique_tag_here',
        backgroundColor: AppColors.buttonlightmode,
        onPressed: () {
          addpersonaldata();
        },
        child: Icon(Icons.add),),
);
  }

  Future<void>deleteday(PersonalMood daydata){
    return daydata.delete();
  }

  Future<void> addpersonaldata() {
    return showDialog(
        context: context,
        builder: (context) {
          return BlocProvider(
            create: (context) => PersonalMoodBloc(),
            child: Form(
              key: _formkey,
              child: AlertDialog(
                title: UiHelpers.Customtext(text: "Add Your Daily Data",
                    fontsize: 18,
                    fontfamily: "bold",
                    context: context),
                content: SingleChildScrollView(
                  child: Column(
                    children: [
                      BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
                        builder: (context, states) {
                          return BlocBuilder<ImageBloc, ImageStates>(
                              builder: (context, state) {
                                final image = state.image;
                                if(image != null && image.path.isNotEmpty){
                                  context.read<PersonalMoodBloc>().add(AddDayImage(image: image.path.toString()));
                                }
                                return InkWell(
                                  onTap: (){
                                    showImagePickerDialog(
                                        context,
                                        ()=>context.read<ImageBloc>().add(GalleryCapture()),
                                        ()=>context.read<ImageBloc>().add(CameraCapture()),
                                        ()=>context.read<ImageBloc>().add(DeleteImage())
                                    );
                                  },
                                  child: CircleAvatar(
                                    backgroundColor: AppColors.scaffolddarkmode.withOpacity(0.1),
                                    radius: 70,
                                    backgroundImage: image != null && image.path.isNotEmpty?
                                    FileImage(File(image.path.toString())):null,
                                    child: image==null || image.path.isEmpty?
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt_outlined),
                                        UiHelpers.Customtext(text: "Add your day image",
                                            fontsize: 12,
                                            context: context)
                                      ],
                                    ):null
                                  ),
                                );
                              });
                        },
                      ),

                      SizedBox(height: 20,),

                      BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(builder: (context,state){
                        return
                        UiHelpers.Customtextfield(hinttext: "DatTitle",
                            controller: titlecontroller,
                            context: context,
                            preffixicon: Icon(Icons.emoji_emotions_outlined),
                            func: (value)=>context.read<PersonalMoodBloc>().add(AddDayTitle(title: value)),
                            textinputtype: TextInputType.text);

                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(builder: (context,state){
                        return UiHelpers.Customtextfield(hinttext: "Description",
                            controller: descriptioncontroller,
                            context: context,
                            height: 100,
                            preffixicon: Icon(Icons.description),
                            textinputtype: TextInputType.text,
                            func: (value)=>context.read<PersonalMoodBloc>().add(AddDayDescription(description: value))
                        );
                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(builder: (context,state){
                        return UiHelpers.Customtextfield(hinttext: "Percent",
                          controller: persentcontroller,
                          context: context,
                          preffixicon: Icon(Icons.percent),
                          textinputtype: TextInputType.number,
                          func: (value)=>context.read<PersonalMoodBloc>().add(AddDayPercent(daypercent: value))
                        );
                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<PersonalMoodBloc,PersonalMoodStates>(
                          builder: (context,state){
                        return CustomCategry(
                          icon: Icon(Icons.category),
                          child:
                        DropdownButtonHideUnderline(
                            child:  DropdownButton<String>(
                              value: state.moodlist.contains(state.categry) && state.categry.isNotEmpty
                                  ? state.categry
                                  : null, // default to null if not in list
                              hint: Text(
                                "Category",
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                              icon: Icon(Icons.arrow_drop_down),
                              isExpanded: true,
                              items: state.moodlist.map((mood) {
                                return DropdownMenuItem(
                                  value: mood,
                                  child: Text(
                                    mood,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                context
                                    .read<PersonalMoodBloc>()
                                    .add(AddDayCategry(categry: value!));
                              },
                            )

                        ),) ;}),

                      SizedBox(height: 5,),

                      BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
                      builder: (context, state) {
                        return InkWell(
                        onTap: ()async{
                          DateTime?datetime = await showDatePicker(
                              context: context,
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now());
                          if(datetime != null){
                            context.read<PersonalMoodBloc>().add(AddDayDateTime(dateTime: datetime));
                          }
                        },child: CustomCategry(
                            icon: Icon(Icons.calendar_month_outlined),
                            child: Text("${state.dateTime.day}/${state.dateTime.month}/${state.dateTime.year}")),
                      );
                        },)
                        ],
                  ),
                ),
                actions: [

                  BlocListener<PersonalMoodBloc,PersonalMoodStates>(listener: (context,state){
                    if(state.authStates == AuthStates.failures){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something Wrong!!")));
                    }else if(state.authStates == AuthStates.success){
                      Navigator.pop(context);
                      titlecontroller.clear();
                      descriptioncontroller.clear();
                      persentcontroller.clear();
                      context.read<ImageBloc>().add(DeleteImage());
                    }
                  },
                  child:BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
                    builder: (context, states) {
                      return BlocBuilder<ImageBloc, ImageStates>(
                        builder: (context, state) {
                          return TextButton(onPressed: (){
                            if(_formkey.currentState!.validate()){
                              if(state.image == null && state.image!.path.isEmpty){
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please Add Image")));
                              }
                              else{
                                context.read<PersonalMoodBloc>().add(AddDataInHive());


                              }
                            }
                          },
                            child: BlocBuilder<PersonalMoodBloc, PersonalMoodStates>(
                              builder: (context, states) {
                                return BlocBuilder<ImageBloc,ImageStates>(builder: (context,state){
                                  switch(states.authStates){
                                    case AuthStates.initial:
                                    case AuthStates.success:
                                    case AuthStates.failures:
                                    case AuthStates.exist:
                                      return Text("Add",style: TextStyle(fontSize: 18,fontFamily: "bold",color: Colors.red),);
                                    case AuthStates.loading:
                                      return SpinKitFadingCircle(
                                          controller: _controller,
                                          color: Theme.of(context).brightness ==Brightness.dark
                                              ? AppColors.scaffoldlightmode
                                              : AppColors.scaffolddarkmode
                                      );


                                  }
                                });
                              },
                            ),
                          );
                        },
                      );
                    },
                  )
                        ),


                  UiHelpers.Customtextbutton(
                      buttonname: "Cancel",
                      callback: () {
                        Navigator.pop(context);
                      })
                ],
              ),
            ),
          );
        });
  }

  Future<void> editpersondata(PersonalMood moodData) {
    titlecontroller.text = moodData.title;
    descriptioncontroller.text = moodData.description;
    persentcontroller.text = moodData.percent;
    return showDialog(
        context: context,
        builder: (context) {
          return BlocProvider.value(
            value: context.read<Editpersonbloc>()..add(EditAddDayDetail(personalMood: moodData)),
            child: Form(
              key: _formkey,
              child: AlertDialog(
                title: UiHelpers.Customtext(text: "Add Your Daily Data",
                    fontsize: 18,
                    fontfamily: "bold",
                    context: context),
                content: SingleChildScrollView(
                  child: Column(
                    children: [
                      BlocBuilder<Editpersonbloc, Editpersonmoodstates>(
                        builder: (context, states) {
                          return BlocBuilder<ImageBloc, ImageStates>(
                            builder: (context, state) {
                              final image = state.image;
                              String? imagePath;
                              if (image != null && image.path.isNotEmpty) {
                                imagePath = image.path;
                                context.read<Editpersonbloc>().add(EditDayImage(image: image.path.toString()));
                              } else {
                               imagePath = moodData.image;
                              }
                              return Stack(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      showImagePickerDialog(
                                        context,
                                            () => context.read<ImageBloc>().add(GalleryCapture()),
                                            () => context.read<ImageBloc>().add(CameraCapture()),
                                            () => context.read<ImageBloc>().add(DeleteImage()),
                                      );
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: AppColors.scaffolddarkmode.withOpacity(0.1),
                                      radius: 70,
                                      backgroundImage: imagePath != null && imagePath.isNotEmpty
                                          ? FileImage(File(imagePath).absolute)
                                          : null,
                                      child: (imagePath == null || imagePath.isEmpty)
                                          ? Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.camera_alt_outlined),
                                          UiHelpers.Customtext(
                                            text: "Add product image",
                                            fontsize: 12,
                                            context: context,
                                          ),
                                        ],
                                      )
                                          : null,
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),

                      SizedBox(height: 20,),

                      BlocBuilder<Editpersonbloc,Editpersonmoodstates>(builder: (context,state){
                        return
                          UiHelpers.Customtextfield(hinttext: "DatTitle",
                              controller: titlecontroller,
                              context: context,
                              preffixicon: Icon(Icons.emoji_emotions_outlined),
                              func: (value)=>context.read<Editpersonbloc>().add(EditDayTitle(title: value)),
                              textinputtype: TextInputType.text);

                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<Editpersonbloc,Editpersonmoodstates>(builder: (context,state){
                        return UiHelpers.Customtextfield(hinttext: "Description",
                            controller: descriptioncontroller,
                            context: context,
                            height: 100,
                            preffixicon: Icon(Icons.description),
                            textinputtype: TextInputType.text,
                            func: (value)=>context.read<Editpersonbloc>().add(EditDayDescription(description: value))
                        );
                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<Editpersonbloc,Editpersonmoodstates>(builder: (context,state){
                        return UiHelpers.Customtextfield(hinttext: "Percent",
                            controller: persentcontroller,
                            context: context,
                            preffixicon: Icon(Icons.percent),
                            textinputtype: TextInputType.number,
                            func: (value)=>context.read<Editpersonbloc>().add(EditDayPercent(daypercent: value))
                        );
                      }),

                      SizedBox(height: 5,),

                      BlocBuilder<Editpersonbloc,Editpersonmoodstates>(
                          builder: (context,state){
                            return CustomCategry(
                              icon: Icon(Icons.category),
                              child:
                              DropdownButtonHideUnderline(
                                  child:  DropdownButton<String>(
                                    value: state.moodlist.contains(state.categry) && state.categry.isNotEmpty
                                        ? state.categry
                                        : null, // default to null if not in list
                                    hint: Text(
                                      "Category",
                                      style: TextStyle(color: Colors.grey.shade600),
                                    ),
                                    icon: Icon(Icons.arrow_drop_down),
                                    isExpanded: true,
                                    items: state.moodlist.map((mood) {
                                      return DropdownMenuItem(
                                        value: mood,
                                        child: Text(
                                          mood,
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      context
                                          .read<Editpersonbloc>()
                                          .add(EditDayCategry(categry: value!));
                                    },
                                  )

                              ),) ;}),

                      SizedBox(height: 5,),

                    ],
                  ),
                ),
                actions: [

                  BlocListener<Editpersonbloc,Editpersonmoodstates>(listener: (context,state){
                    if(state.authStates == AuthStates.failures){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong!")));
                    } else if(state.authStates == AuthStates.success){
                      Navigator.pop(context);
                      titlecontroller.clear();
                      descriptioncontroller.clear();
                      persentcontroller.clear();

                      // ✅ Reset selection and image
                      context.read<ImageBloc>().add(DeleteImage());
                      context.read<PersonalMoodBloc>().add(HideVisibility());
                    }
                  },
                      child:BlocBuilder<Editpersonbloc, Editpersonmoodstates>(
                        builder: (context, states) {
                          return BlocBuilder<ImageBloc, ImageStates>(
                            builder: (context, state) {
                              return TextButton(onPressed: (){
                                if(_formkey.currentState!.validate()){
                                    context.read<Editpersonbloc>().add(EditDateDetail());
                                    context.read<ImageBloc>().add(DeleteImage());
                                }
                              },
                                child: BlocBuilder<Editpersonbloc, Editpersonmoodstates>(
                                  builder: (context, states) {
                                    return BlocBuilder<ImageBloc,ImageStates>(builder: (context,state){
                                      switch(states.authStates){
                                        case AuthStates.initial:
                                        case AuthStates.success:
                                        case AuthStates.failures:
                                        case AuthStates.exist:
                                          return Text("Edit",style: TextStyle(fontSize: 18,fontFamily: "bold",color: Colors.red),);
                                        case AuthStates.loading:
                                          return SpinKitFadingCircle(
                                              controller: _controller,
                                              color: Theme.of(context).brightness ==Brightness.dark
                                                  ? AppColors.scaffoldlightmode
                                                  : AppColors.scaffolddarkmode
                                          );


                                      }
                                    });
                                  },
                                ),
                              );
                            },
                          );
                        },
                      )
                  ),


                  UiHelpers.Customtextbutton(
                      buttonname: "Cancel",
                      callback: () {
                        Navigator.pop(context);
                      })
                ],
              ),
            ),
          );
        });
  }

}

class CustomCategry extends StatelessWidget {
  CustomCategry({super.key,required this.child,required this.icon});

  Widget child;
  Icon icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 370,
        height:50,
        child: Card(
            elevation: 10,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.textfielddarkmode
                : AppColors.textfieldlightmode,
            child:Row(
              children: [
                SizedBox(width: 15,),
                icon,
                SizedBox(width: 10,),
                Expanded(child: child)
              ],
            )
        ));
  }
}

// class CustomMoodcard extends StatelessWidget {
//    CustomMoodcard({super.key,
//      required this.datetime,
//      required this.imagepath,
//      required this.title,
//      required this.subtitle,
//      required this.percent,
//      required this.ontap,
//      required this.longpress
//    });
//
//   String datetime;
//   String imagepath;
//   String title;
//   String subtitle;
//   String percent;
// VoidCallback ontap;
// VoidCallback longpress;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0),
//       child: InkWell(
//         onLongPress: (){longpress();},
//         onTap: (){ontap();},
//         child: Card(
//           elevation: 10,
//           color: Theme.of(context).brightness == Brightness.dark
//           ? Colors.blue.shade100
//           : Colors.blue.shade50,
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                    CustomDateCard(
//                       child: Padding(padding: EdgeInsets.all(8),
//                   child: UiHelpers.Customtext(text: datetime,
//                       fontsize: 20,
//                       fontfamily: "bold",
//                       context: context),)),
//
//                 ],
//               ),
//               SizedBox(height: 20,),
//
//               ListTile(
//
//
//                 leading: CircleAvatar(
//                   backgroundImage: FileImage(File(imagepath)),
//                 ),
//                 title: UiHelpers.Customtext(text: title,
//                     fontsize: 20,
//                     fontfamily: "bold",
//                     context: context),
//                 subtitle: UiHelpers.Customtext(text: subtitle,
//                     fontsize: 12,
//                     fontfamily: "bold",
//                     context: context),
//                 trailing: UiHelpers.Customtext(text:"${percent}%",
//                     fontsize: 12,
//                     fontfamily: "bold",
//                     context: context),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


class CustomMoodCard extends StatelessWidget {
  const CustomMoodCard({
    super.key,
    required this.datetime,
    required this.imagepath,
    required this.title,
    required this.subtitle,
    required this.percent,
    required this.ontap,
    required this.longpress,
    this.isSelected = false,
  });

  final String datetime;
  final String imagepath;
  final String title;
  final String subtitle;
  final String percent;
  final VoidCallback ontap;
  final VoidCallback longpress;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    Color cardColor;
    double percentageValue = double.tryParse(percent) ?? 0.0;
    if (percentageValue >= 70) {
      cardColor = AppColors.positiveMood.withOpacity(0.2);
    } else if (percentageValue >= 40) {
      cardColor = AppColors.neutralMood.withOpacity(0.2);
    } else {
      cardColor = AppColors.negativeMood.withOpacity(0.2);
    }

    if (isSelected) {
      cardColor = Theme.of(context).brightness == Brightness.dark
          ? AppColors.primaryDark.withOpacity(0.3)
          : AppColors.primaryLight.withOpacity(0.3);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 20, vertical: AppSizes.p8),
      child: InkWell(
        onLongPress: longpress,
        onTap: ontap,
        borderRadius: BorderRadius.circular(AppSizes.p12),
        child: Card(
          elevation: isSelected ? AppSizes.p8 : AppSizes.p4,
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.p12),
            side: isSelected
                ? BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.primaryDark
                    : AppColors.primaryLight,
                width: 2)
                : BorderSide.none,
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.p12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.p8, vertical: AppSizes.p4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.cardDark
                          : AppColors.cardLight,
                      borderRadius: BorderRadius.circular(AppSizes.p8),
                    ),
                    child: UiHelpers.Customtext(
                      text: datetime,
                      fontsize: AppSizes.p12,
                      fontfamily: "bold",
                      context: context,
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.p12),
                Row(
                  children: [
                    CircleAvatar(
                      radius: AppSizes.p32,
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.textfielddarkmode
                          : AppColors.textfieldlightmode,
                      backgroundImage: imagepath.isNotEmpty
                          ? FileImage(File(imagepath))
                          : null,
                      child: imagepath.isEmpty
                          ? Icon(Icons.person,
                          size: AppSizes.p32,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.textColorDark
                              : AppColors.textColorLight)
                          : null,
                    ),
                    SizedBox(width: AppSizes.p16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UiHelperss.Customtext(
                            text: title,
                            fontsize: 18,
                            fontfamily: "bold",
                            context: context,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(height: AppSizes.p4),
                          UiHelperss.Customtext(
                            text: subtitle,
                            fontsize: 12,
                            fontfamily: "regular",
                            context: context,
                            color: Colors.grey.shade700,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: AppSizes.p16),
                    Column(
                      children: [
                        UiHelperss.Customtext(
                          text: "$percent%",
                          fontsize: AppSizes.p16,
                          fontfamily: "bold",
                          context: context,
                          fontWeight: FontWeight.bold,
                        ),
                        // You could add a LinearProgressIndicator here for a visual percentage
                        SizedBox(
                          width: AppSizes.p48,
                          child: LinearProgressIndicator(
                            value: (double.tryParse(percent) ?? 0.0) / 100,
                            backgroundColor: Colors.grey.shade300,
                            color: percentageValue >= 70
                                ? AppColors.positiveMood
                                : (percentageValue >= 40
                                ? AppColors.neutralMood
                                : AppColors.negativeMood),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


