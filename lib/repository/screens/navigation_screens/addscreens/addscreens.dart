import 'dart:io';

import 'package:expence_tracker_app/bloc/dailydatabloc/dailydatabloc.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydataevent.dart';
import 'package:expence_tracker_app/bloc/dailydatabloc/dailydatastates.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imageevent.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagesbloc.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagestates.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/repository/screens/authscreens/profiledetails.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/navigationsscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Addscreens extends StatefulWidget {
  const Addscreens({super.key});

  @override
  State<Addscreens> createState() => _AddscreensState();
}


class _AddscreensState extends State<Addscreens> {
  TextEditingController productnamecontroller  = TextEditingController();
  TextEditingController descriptioncontroller  =TextEditingController();
  TextEditingController pricecontroller = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  
  late DailyDataBloc _dailyDataBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dailyDataBloc = DailyDataBloc();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => _dailyDataBloc,
      child: Scaffold(
        appBar: AppBar(
          title: UiHelpers.Customtext(text: "Add Your Daily Data",
              fontsize: 20,
              fontfamily: "bold",
              context: context),
          centerTitle: true,
        ),
        body: Center(
          child: Form(
            key: _formkey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocBuilder<DailyDataBloc, DailyDataStates>(
                  builder: (context, state) {
                    return BlocBuilder<ImageBloc, ImageStates>(
                    builder: (context, state) {
                      final image = state.image;
                        if(image!= null && image.path.isNotEmpty){
                          context.read<DailyDataBloc>().add(AddProductImage(image: image.path.toString()));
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
                              radius: screenSize.width * 0.20,
                              backgroundColor:Theme.of(context).brightness == Brightness.dark?
                              AppColors.textfielddarkmode
                              : AppColors.scaffolddarkmode.withOpacity(0.1),
                              backgroundImage: image != null && image.path.isNotEmpty
                                  ? FileImage(File(image.path).absolute)
                                  : null,
                              child: (image == null || image.path.isEmpty)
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
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: InkWell(
                              onTap: () {
                                showImagePickerDialog(
                                  context,
                                      () => context.read<ImageBloc>().add(GalleryCapture()),
                                      () => context.read<ImageBloc>().add(CameraCapture()),
                                      () => context.read<ImageBloc>().add(DeleteImage()),
                                );
                              },
                              child: CircleAvatar(
                                backgroundColor: AppColors.scaffolddarkmode,
                                radius: screenSize.width * 0.05, // ← Fix radius too (was 0.5 = too large)
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: AppColors.scaffoldlightmode,
                                  size: screenSize.width * 0.035,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              
                  SizedBox(height: 20,),
                 BlocBuilder<DailyDataBloc,DailyDataStates>(builder: (context,state){
                   return  UiHelpers.Customtextfield(hinttext: "Product Name",
                     controller: productnamecontroller,
                     preffixicon: Icon(Icons.transfer_within_a_station),
                      func: (value){
                     context.read<DailyDataBloc>().add(ChangeTitie(title: value));
                      },
                     context: context, textinputtype: TextInputType.text,
                   );
                 }),
              
                  SizedBox(height: 10,),
              
                  BlocBuilder<DailyDataBloc,DailyDataStates>(builder: (context,state){
                    return  UiHelpers.Customtextfield(hinttext: "Desciption",
                      height: 100,
                      controller: descriptioncontroller,
                      preffixicon: Icon(Icons.description),
                      func: (value){
                        context.read<DailyDataBloc>().add(ChangeDescription(description: value));
                      },
                      context: context, textinputtype: TextInputType.text,
                    );
                  }),
              
                  SizedBox(height: 10,),
              
                  BlocBuilder<DailyDataBloc,DailyDataStates>(builder: (context,state){
                    return  UiHelpers.Customtextfield(hinttext: "Product Price",
                      controller: pricecontroller,
                      preffixicon: Icon(Icons.price_change),
                      func: (value){
                      var price =double.parse(pricecontroller.text);
                        context.read<DailyDataBloc>().add(AddProductPrice(price: price));
                      },
                      context: context, textinputtype: TextInputType.number,
                    );
                  }),
              
                  SizedBox(height: 10,),
              
                  BlocBuilder<DailyDataBloc,DailyDataStates>(builder: (context,state){
                    return InkWell(
                      onTap: ()async{
                        DateTime? datetime =await showDatePicker(
                            context: context,
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now()
                        );
                        if(datetime != null){
                          context.read<DailyDataBloc>().add(AddDatedTime(dateTime: datetime));
                        }
                      },
                      child: CustomCalender(
                          child: Text(
                            "${state.dateTime.day}/${state.dateTime.month}/${state.dateTime.year}",
                          style: TextStyle(
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.hintdarkmode
                                  : AppColors.hintlightmode,
                              fontSize: 17,
                              fontFamily: "bold"
                          ),),),
                    );
                  }),
                  SizedBox(height: 20,),
                  BlocBuilder<DailyDataBloc, DailyDataStates>(
                  builder: (context, states) {
                    return BlocBuilder<ImageBloc,ImageStates>(
                        builder: (context,state){
                          final image = state.image;
                    return UiHelpers.CustomButton(buttonname: "Add Data",
                        callback: (){
                      if(_formkey.currentState!.validate()){
                        if(image == null || image.path.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please Upload Images")));
                        }
                        else{
                          context.read<DailyDataBloc>().add(AddDataInHive());
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Navigationsscreens()));
                          context.read<ImageBloc>().add(DeleteImage());
                          pricecontroller.clear();
                          productnamecontroller.clear();
                          descriptioncontroller.clear();
                        }
                      }
                        });
                  });
                },
              )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class CustomCalender extends StatelessWidget {
   CustomCalender({super.key,required this.child});

  Widget child;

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
              Icon(Icons.calendar_month_outlined),
              SizedBox(width: 10,),
              child
            ],
          )
          ));
  }
}
