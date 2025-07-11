


import 'dart:io';

import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
import 'package:expence_tracker_app/bloc/databloc/datastates.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart'; // Reusing your existing UiHelpers
import 'package:expence_tracker_app/domain/constants/appcolors.dart'; // Reusing your existing AppColors
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Detaildailydata extends StatefulWidget {
  const Detaildailydata({super.key});

  @override
  State<Detaildailydata> createState() => _DetaildailydataState();
}

class _DetaildailydataState extends State<Detaildailydata> {
  @override
  Widget build(BuildContext context) {
    // Determine theme-based colors for consistent design
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTextColor = isDarkMode ? Colors.white : Colors.black87;
    final Color secondaryTextColor = isDarkMode ? Colors.white70 : Colors.grey.shade600;
    final Color cardBackgroundColor = isDarkMode ? AppColors.textfielddarkmode : Colors.white;
    final Color appBarColor = isDarkMode ? AppColors.scaffolddarkmode : Theme.of(context).primaryColor; // Example: use primary color for light mode app bar

    return Scaffold(
      appBar: AppBar(
        title: UiHelpers.Customtext(
          text: "Expense Details", // More descriptive title
          fontsize: 22,
          fontfamily: "bold",
          context: context,
        ),
        centerTitle: true,
        backgroundColor: appBarColor, // Apply theme-based app bar color
        elevation: 4, // Add a subtle shadow to the app bar
        iconTheme: IconThemeData(color: isDarkMode ? Colors.white : Colors.white), // White back arrow
      ),
      body: BlocBuilder<DataBloc, DataStates>(
        builder: (context, state) {
          final user = state.data;
          if (user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 80, color: secondaryTextColor),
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
                    color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200, // Placeholder background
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
                            Icon(Icons.broken_image_outlined, size: 60, color: secondaryTextColor),
                            const SizedBox(height: 8),
                            Text("Image not loaded", style: TextStyle(color: secondaryTextColor)),
                          ],
                        ),
                      );
                    },
                  )
                      : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported_outlined, size: 60, color: secondaryTextColor),
                        const SizedBox(height: 8),
                        Text("No image available", style: TextStyle(color: secondaryTextColor)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30), // Spacing below image

                // Product Details Card
                CustomDetailInfoCard(
                  cardColor: cardBackgroundColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Align text to start
                    children: [
                      CustomDetailItem(
                        icon: Icons.label_outline,
                        head: "Product Name",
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
                        head: "Price",
                        detail: "PKR ${user.price.toString()}", // Add currency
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

/// A custom card for grouping detailed information.
class CustomDetailInfoCard extends StatelessWidget {
  final Widget child;
  final Color cardColor;

  const CustomDetailInfoCard({
    super.key,
    required this.child,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6, // Increased elevation for more depth
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // Consistent rounded corners
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0), // Generous padding
        child: child,
      ),
    );
  }
}

/// A single item displaying a detail (e.g., Product Name, Price).
class CustomDetailItem extends StatelessWidget {
  final IconData icon;
  final String head;
  final String detail;
  final Color primaryTextColor;
  final Color secondaryTextColor;

  const CustomDetailItem({
    super.key,
    required this.icon,
    required this.head,
    required this.detail,
    required this.primaryTextColor,
    required this.secondaryTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Align icon and text to top
      children: [
        Icon(icon, size: 28, color: Theme.of(context).primaryColor), // Accent color for icon
        const SizedBox(width: 15),
        Expanded( // Ensures text wraps if long
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UiHelpers.Customtext(
                text: head,
                fontsize: 18,
                fontfamily: "bold", // Make heading bold
                context: context,
                // color: secondaryTextColor, // Slightly muted for the heading label
              ),
              const SizedBox(height: 4), // Small spacing
              UiHelpers.Customtext(
                text: detail,
                fontsize: 18,
                context: context,
                // color: primaryTextColor, // Stronger color for the actual detail
              ),
            ],
          ),
        ),
      ],
    );
  }
}
















//
//
// import 'dart:io';
//
// import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
// import 'package:expence_tracker_app/bloc/databloc/datastates.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
// import 'package:expence_tracker_app/domain/constants/appcolors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../profilescreens/profilescreens.dart';
//
//
// class Detaildailydata extends StatefulWidget {
//   const Detaildailydata({super.key});
//
//   @override
//   State<Detaildailydata> createState() => _DetaildailydataState();
// }
//
// class _DetaildailydataState extends State<Detaildailydata> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: UiHelpers.Customtext(text: "Detail Daily data",
//             fontsize: 20,
//             fontfamily: "bold",
//             context: context),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           children: [
//             BlocBuilder<DataBloc,DataStates>(builder: (context,state){
//               final user = state.data;
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                 child: Column(
//                   children: [
//                     SizedBox(height: 20,),
//                     Container(
//                       height:300,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(image: FileImage(File(user!.image.toString()).absolute)),
//                         borderRadius: BorderRadius.circular(80)
//                       ),
//                     ),
//                     SizedBox(height: 30,),
//
//                     CustomDetailCard(child: Column(
//                       children: [
//                         CustomColumn(head: "ProductName", detail: user.title),
//                         CustomColumn(head: "Detail", detail: user.description),
//                         CustomColumn(head: "Price", detail: user.price.toString()),
//                         CustomColumn(head: "DateTime",
//                             detail:"${user.dateTime.day}-${user.dateTime.month}-${user.dateTime.year}" )
//                       ],
//                     ))
//                   ],
//                 ),
//               );
//             })
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// class CustomDetailCard extends StatelessWidget {
//    CustomDetailCard({super.key,required this.child});
//
//   Widget child;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 8,
//       color: Theme.of(context).brightness == Brightness.dark
//       ? AppColors.textfielddarkmode
//       : AppColors.textfieldlightmode,
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child:child
//       ),
//     );
//   }
// }
//
//
// class CustomColumn extends StatelessWidget {
//    CustomColumn({super.key,required this.head,required this.detail});
//
//   String head;
//   String detail;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         UiHelpers.Customtext(text:  head,
//             fontsize: 20,
//             fontfamily: "bold",
//             context: context),
//         UiHelpers.Customtext(text: detail,
//             fontsize: 14,
//             context: context),
//         Divider(
//           color: Theme.of(context).brightness == Brightness.dark
//               ? AppColors.scaffoldlightmode
//               : AppColors.scaffolddarkmode,
//         ),
//       ],
//     );
//   }
// }
