

import 'dart:io';

import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../bloc/databloc/databloc.dart';
import '../../../../bloc/databloc/datastates.dart';
import '../../../../domain/constants/appcolors.dart';
import '../homescreens/detailscreens/detaildailydata.dart';

class Mooddetailscreens extends StatefulWidget {
  const Mooddetailscreens({super.key});

  @override
  State<Mooddetailscreens> createState() => _MooddetailscreensState();
}

class _MooddetailscreensState extends State<Mooddetailscreens> {


  @override
  Widget build(BuildContext context) {

    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTextColor = isDarkMode ? Colors.white : Colors.black87;
    final Color secondaryTextColor = isDarkMode ? Colors.white70 : Colors.grey.shade600;
    final Color cardBackgroundColor = isDarkMode ? AppColors.textfielddarkmode : Colors.white;
    final Color appBarColor = isDarkMode ? AppColors.scaffolddarkmode : Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(text: "Mood Detail",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
      ),
      body: BlocBuilder<DataBloc, DataStates>(
        builder: (context, state) {
          final user = state.personalMood;
          if (user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 80,),
                  const SizedBox(height: 20),
                  UiHelpers.Customtext(
                    text: "No expense data found.",
                    fontsize: 18,
                    fontfamily: "bold",
                    context: context,
                    // color: primaryTextColor,
                  ),
                  const SizedBox(height: 10),
                  UiHelpers.Customtext(
                    text: "Please go back and select an item.",
                    fontsize: 14,
                    context: context,
                    // color: secondaryTextColor,
                  ),
                ],
              ),
            );
          }

          // Check if the image file actually exists
          final File imageFile = File(user.image.toString());
          final bool imageExists = imageFile.existsSync();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0), // Generous overall padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch children to fill width
              children: [
                // Product Image
                Container(
                  height: 350, // Fixed height for image
                  decoration: BoxDecoration(
                    // color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200, // Placeholder background
                    borderRadius: BorderRadius.circular(20), // More rounded corners
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias, // Clip children to rounded corners
                  child: imageExists
                      ? Image.file(
                    imageFile,
                    fit: BoxFit.cover, // Cover the container, crop if necessary
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.broken_image_outlined, size: 60,),
                            const SizedBox(height: 8),
                            Text("Image not loaded",),
                          ],
                        ),
                      );
                    },
                  )
                      : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported_outlined, size: 60,),
                        const SizedBox(height: 8),
                        Text("No image available",),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30), // Spacing below image

                // Product Details Card
                CustomDetailInfoCard(
                  cardColor:
                  cardBackgroundColor
                  ,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Align text to start
                    children: [
                      CustomDetailItem(
                        icon: Icons.label_outline,
                        head: "Day Title",
                        detail: user.title,
                        primaryTextColor: primaryTextColor,
                        secondaryTextColor: secondaryTextColor,
                      ),
                      const Divider(height: 24, thickness: 0.8), // Subtle divider
                      CustomDetailItem(
                        icon: Icons.description_outlined,
                        head: "Description",
                        detail: user.description,
                        primaryTextColor: primaryTextColor,
                        secondaryTextColor: secondaryTextColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20), // Spacing between cards

                // Price and Date Card
                CustomDetailInfoCard(
                  cardColor: cardBackgroundColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Align text to start
                    children: [
                      CustomDetailItem(
                        icon: Icons.attach_money_outlined,
                        head: "Percentage",
                        detail: "${user.percent.toString()}%", // Add currency
                        primaryTextColor: primaryTextColor,
                        secondaryTextColor: secondaryTextColor,
                      ),
                      const Divider(height: 24, thickness: 0.8), // Subtle divider
                      CustomDetailItem(
                        icon: Icons.calendar_today_outlined,
                        head: "Date",
                        detail: "${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}",
                        primaryTextColor: primaryTextColor,
                        secondaryTextColor: secondaryTextColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
