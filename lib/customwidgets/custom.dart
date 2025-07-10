

import 'dart:io';

import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'package:flutter/material.dart';

class AppSizes {
  static const double p4 = 4.0;
  static const double p8 = 8.0;
  static const double p12 = 12.0;
  static const double p16 = 16.0;
  static const double p20 = 20.0;
  static const double p24 = 24.0;
  static const double p32 = 32.0;
  static const double p48 = 48.0;
  static const double p64 = 64.0;
}

class UiHelperss {
  static Widget Customtext({
    required String text,
    double fontsize = 16,
    String fontfamily = "regular",
    required BuildContext context,
    Color? color,
    FontWeight? fontWeight,
    TextAlign textAlign = TextAlign.start,
  }) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontsize,
        fontFamily: fontfamily,
        color: color ?? (Theme.of(context).brightness == Brightness.dark
            ? AppColors.textdarkmode
            : AppColors.textlightmode),
        fontWeight: fontWeight,
      ),
    );
  }

  static Widget Customtextfield({
    required String hinttext,
    TextEditingController? controller,
    required BuildContext context,
    Widget? preffixicon,
    TextInputType textinputtype = TextInputType.text,
    double height = 50,
    void Function(String)? func,
    String? Function(String?)? validator,
    bool readOnly = false,
  }) {
    return SizedBox(
      height: height,
      child: Card(
        elevation: 4,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.textfielddarkmode
            : AppColors.textfieldlightmode,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.p8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.p12),
          child: TextFormField(
            readOnly: readOnly,
            controller: controller,
            keyboardType: textinputtype,
            onChanged: func,
            validator: validator,
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.hintdarkmode
                  : AppColors.hintlightmode,
            ),
            decoration: InputDecoration(
              hintText: hinttext,
              hintStyle: TextStyle(
                color: Colors.grey.shade600,
              ),
              prefixIcon: preffixicon,
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
      ),
    );
  }

  static Widget Customtextbutton({
    required String buttonname,
    required VoidCallback callback,
  }) {
    return TextButton(
      onPressed: callback,
      child: Text(
        buttonname,
        style: TextStyle(
          fontSize: AppSizes.p16,
          fontFamily: "bold",
          color: Colors.red,
        ),
      ),
    );
  }

  static void showImagePickerDialog(
      BuildContext context,
      VoidCallback onGallery,
      VoidCallback onCamera,
      VoidCallback onDelete,
      ) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            child: const Text('Pick from Gallery'),
            onPressed: () {
              Navigator.pop(context);
              onGallery();
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Take Photo'),
            onPressed: () {
              Navigator.pop(context);
              onCamera();
            },
          ),
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              onDelete();
            },
            child: const Text('Delete Image'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
      ),
    );
  }
}