
import 'dart:io';

import 'package:expence_tracker_app/bloc/edituserbloc/edituserbloc.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserevent.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserstates.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../bloc/dailydatabloc/dailydatabloc.dart';
import '../../../../bloc/dailydatabloc/dailydataevent.dart';
import '../../../../bloc/dailydatabloc/dailydatastates.dart';
import '../../../../bloc/imagepickerbloc/imageevent.dart';
import '../../../../bloc/imagepickerbloc/imagesbloc.dart';
import '../../../../bloc/imagepickerbloc/imagestates.dart';
import '../../../../customwidgets/uihelpers.dart';
import '../../../../domain/constants/appcolors.dart';
import '../../authscreens/profiledetails.dart';
import '../addscreens/addscreens.dart';
import '../navigationsscreens.dart';

class Editdailyscreens extends StatefulWidget {
  const Editdailyscreens({super.key,required this.user});

  final DailyData user;

  @override
  State<StatefulWidget> createState() {
    return _Editdailyscreens();
  }


}

class _Editdailyscreens extends State<Editdailyscreens> {
  TextEditingController productnamecontroller  = TextEditingController();
  TextEditingController descriptioncontroller  =TextEditingController();
  TextEditingController pricecontroller = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  late EditUserBloc _dailyDataBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dailyDataBloc = EditUserBloc();
    _dailyDataBloc.add(GetUserData(user: widget.user));
    productnamecontroller.text = widget.user.title;
    descriptioncontroller.text = widget.user.description;
    pricecontroller.text = widget.user.price.toString();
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocBuilder<EditUserBloc, EditUserStates>(
                  builder: (context, states) {
                    return BlocBuilder<ImageBloc, ImageStates>(
                      builder: (context, state) {
                        final image = state.image;
                        String? imagePath;
                        if (image != null && image.path.isNotEmpty) {
                          imagePath = image.path;
                          context.read<EditUserBloc>().add(EditProductImage(image: image.path.toString()));
                        } else {
                          imagePath = widget.user.image;
                        }
                        if(image!= null && image.path.isNotEmpty){
                          context.read<EditUserBloc>().add(EditProductImage(image: image.path.toString()));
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
                                backgroundColor: AppColors.scaffolddarkmode.withOpacity(0.1),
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
                                  radius: screenSize.width * 0.05,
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
                BlocBuilder<EditUserBloc,EditUserStates>(builder: (context,state){
                  return  UiHelpers.Customtextfield(hinttext: "Product Name",
                    controller: productnamecontroller,
                    preffixicon: Icon(Icons.transfer_within_a_station),
                    func: (value){
                      context.read<EditUserBloc>().add(EditTitle(title: value));
                    },
                    context: context, textinputtype: TextInputType.text,
                  );
                }),

                SizedBox(height: 10,),

                BlocBuilder<EditUserBloc,EditUserStates>(builder: (context,state){
                  return  UiHelpers.Customtextfield(hinttext: "Description",
                    height: 100,
                    controller: descriptioncontroller,
                    preffixicon: Icon(Icons.description),
                    func: (value){
                      context.read<EditUserBloc>().add(EditDescription(description: value));
                    },
                    context: context, textinputtype: TextInputType.text,
                  );
                }),

                SizedBox(height: 10,),

                BlocBuilder<EditUserBloc,EditUserStates>(builder: (context,state){

                  return  UiHelpers.Customtextfield(hinttext: "Product Price",
                    controller: pricecontroller,
                    preffixicon: Icon(Icons.price_change),
                    func: (value){
                      var price =double.parse(pricecontroller.text);
                      context.read<EditUserBloc>().add(EditProductPrice(price: price));
                    },
                    context: context, textinputtype: TextInputType.text,
                  );
                }),

                SizedBox(height: 20,),
                BlocBuilder<EditUserBloc, EditUserStates>(
                  builder: (context, states) {
                    return BlocBuilder<ImageBloc,ImageStates>(
                        builder: (context,state){
                          final image = state.image;
                          return UiHelpers.CustomButton(buttonname: "Edit Data",
                              callback: (){
                                if(_formkey.currentState!.validate()){
                                  String? imagePath;


                                  if (image != null && image.path.isNotEmpty) {
                                    imagePath = image.path;
                                    context.read<EditUserBloc>().add(EditProductImage(image: imagePath));
                                  } else {

                                    imagePath = widget.user.image;
                                    context.read<EditUserBloc>().add(EditProductImage(image: imagePath));
                                  }
                                  if (imagePath == null || imagePath.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please Upload Image")));
                                    return;
                                  }
                                  context.read<EditUserBloc>().add(EditDateTime(dateTime: widget.user.dateTime));
                                  context.read<EditUserBloc>().add(EditUserData());
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Navigationsscreens()));
                                  context.read<ImageBloc>().add(DeleteImage());
                                  pricecontroller.clear();
                                  productnamecontroller.clear();
                                  descriptioncontroller.clear();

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
    );
  }
}
