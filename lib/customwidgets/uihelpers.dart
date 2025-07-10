



import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelpers {

  static  Customimage({
    required String img,
    double?width,
    double?height
}){
    return Image(image: AssetImage("assets/images/$img"),width: width??300,height: height??300,);
  }

  static Customcircleavatar({
    required double radius,
    String?img,
    Color?color,
    Widget?child
}){
    return CircleAvatar(
      backgroundImage: AssetImage("assets/images/$img"),
      backgroundColor: color??AppColors.buttonlightmode,
      child: child,
      radius: radius,
    );
  }

  static Customtext({
    required String text,
    required double fontsize,
    String?fontfamily,
    required BuildContext context,

}){
    return Text(
      text,
      style: TextStyle(
        fontFamily: fontfamily??"regular",
        fontSize: fontsize,
        color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.textdarkmode
            : AppColors.textlightmode
      ),
    );
  }

  static Customtextbutton({
    required String buttonname,
    required VoidCallback callback,
    double?fontsize,
    Color?color
}){
    return TextButton(onPressed: (){callback();}, child: Text(
      buttonname,
      style: TextStyle(
       fontSize: fontsize??20,
       fontFamily: "bold",
       color:  color??AppColors.buttonlightmode
      ),
    ));
  }

  static CustomButton({
    required String buttonname,
    required VoidCallback callback,
    double?width,
    double?height,
    Color?color
}){
    return SizedBox(
      height: height??50,
      width: width??270,
      child: ElevatedButton(onPressed: (){callback();}, child: Text(
        buttonname,style: TextStyle(
        fontFamily: "bold",
        fontSize: 23,
        color: AppColors.scaffoldlightmode
      ),
      )),
    );
  }

  static Customwidgetbutton({
    required String buttonname,
    required VoidCallback callback,
    double?width,
    double?height,
    Color?color,
    Widget?child
  }){
    return SizedBox(
      height: height??50,
      width: width??270,
      child: ElevatedButton(onPressed: (){callback();}, child:child ),
    );
  }

  static Customtextfield({
    required String hinttext,
    required TextEditingController controller,
    required BuildContext context,
    required TextInputType textinputtype,
    Function(String)?func,
    Icon?preffixicon,
    IconButton?suffixicon,
   bool? obstracttext,
    double?width,
    double?height

}){
    return SizedBox(
      width: width??370,
      height: height??50,
      child: Card(
        elevation: 10,
        color: Theme.of(context).brightness == Brightness.dark
        ? AppColors.textfielddarkmode
        : AppColors.textfieldlightmode,
        child: TextFormField(
        validator: (value){
          if(value == null || value.isEmpty){
            return "Please enter $hinttext";
          }
          return null;
        },
          controller: controller,
          keyboardType: textinputtype,
          obscureText: obstracttext??false,
          onChanged: func,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hinttext,
            hintStyle: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.hintdarkmode
                  : AppColors.hintlightmode,
              fontSize: 17,
              fontFamily: "bold"
            ),
            prefixIcon: preffixicon,
            suffixIcon: suffixicon
          ),
        ),
      ),
    );
  }

}