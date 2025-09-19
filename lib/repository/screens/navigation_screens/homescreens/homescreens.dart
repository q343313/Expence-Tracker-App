

import 'dart:io';

import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
import 'package:expence_tracker_app/bloc/databloc/dataevent.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserbloc.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserevent.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserstates.dart';
import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
import 'package:expence_tracker_app/boxes/boxes.dart';
import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/addscreens/addscreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/detailscreens/detaildailydata.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/drawerscreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/editdailyscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

class Homescreens extends StatefulWidget {
  const Homescreens({super.key});

  @override
  State<Homescreens> createState() => _HomescreensState();
}

class _HomescreensState extends State<Homescreens> {
  TextEditingController searchcontroller = TextEditingController();

  late EditUserBloc _editUserBloc;

  @override
  void initState() {
    super.initState();
    _editUserBloc = EditUserBloc();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _editUserBloc,
      child: Scaffold(
        appBar: AppBar(
          elevation: 1.0,
          actions: [
            IconButton(
                onPressed: () {
                  BlocProvider.of<ThemeCubit>(context).toggletheme();
                },
                icon: Icon(Theme.of(context).brightness == Brightness.light?Icons.dark_mode_outlined:Icons.light_mode)),
          ],
          title: UiHelpers.Customtext(
              text: "Expense Tracker",
              fontsize: 20,
              fontfamily: "bold",
              context: context),
          centerTitle: true,
        ),
        drawer: Drawerscreens(),
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 15),
               UiHelpers.Customtextfield(hinttext: "Search Expence..",
                    controller: searchcontroller,
                    width: 386,
                    context: context,
                    func: (value){
                 setState(() {});
                    },
                    preffixicon: Icon(CupertinoIcons.search),
                    textinputtype: TextInputType.text),
              const SizedBox(height: 20),
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: Boxes.getdailydata().listenable(),
                  builder: (context, Box box, _) {
                    final data = box.values.toList().cast<DailyData>();
                    final groupedData = <String, List<DailyData>>{};

                    for (var item in data) {
                      final dateKey =
                          "${item.dateTime.day}-${item.dateTime.month}-${item.dateTime.year}";

                      if (groupedData.containsKey(dateKey)) {
                        groupedData[dateKey]!.add(item);
                      } else {
                        groupedData[dateKey] = [item];
                      }
                    }
                    if (data.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            UiHelpers.Customimage(
                                img: "daily.png", width: 200, height: 200),
                            const SizedBox(height: 10),
                            UiHelpers.Customtext(
                                text: "No expenses added yet!",
                                fontsize: 16,
                                fontfamily: "bold",
                                context: context),
                            UiHelpers.Customtext(
                                text: "Tap '+' to add your first expense.",
                                fontsize: 14,
                                fontfamily: "regular",
                                context: context),
                          ],
                        ),
                      );
                    } else {
                      return ListView(
                        children: groupedData.entries.map((entry) {
                          final date = entry.key;
                          final items = entry.value;
                          double totalPrice = 0;
                          for (var item in items) {
                            totalPrice += double.tryParse(item.price.toString()) ?? 0;
                          }
                          return CustomCard(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CustomDateCard(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                      child: UiHelpers.Customtext(
                                          text: date.toString(),
                                          fontsize: 18,
                                          fontfamily: "bold",
                                          context: context),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  ...items.map((item) {
                                    return BlocBuilder<EditUserBloc, EditUserStates>(
                                      builder: (context, state) {
                                        String name = item.title;
                                        if(searchcontroller.text == null || searchcontroller.text == ""){
                                          return CustomNewListtile(
                                            path: item.image.toString(),
                                            title: item.title.toString(),
                                            subtitle: item.description,
                                            price: item.price.toString(),
                                            callback: () {
                                              context.read<DataBloc>().add(AddData(data: item));
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Detaildailydata()));
                                            },
                                            editcallback: () {
                                              context.read<EditUserBloc>().add(GetUserData(user: item));
                                              context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => Editdailyscreens(user: item),
                                                ),
                                              );
                                            },
                                            deletecallback: () {
                                              deleteuser(item);
                                            },
                                          );
                                        }else if(name.toLowerCase().contains(searchcontroller.text)){
                                          return CustomNewListtile(
                                            path: item.image.toString(),
                                            title: item.title.toString(),
                                            subtitle: item.description,
                                            price: item.price.toString(),
                                            callback: () {
                                              context.read<DataBloc>().add(AddData(data: item));
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Detaildailydata()));
                                            },
                                            editcallback: () {
                                              context.read<EditUserBloc>().add(GetUserData(user: item));
                                              context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => Editdailyscreens(user: item),
                                                ),
                                              );
                                            },
                                            deletecallback: () {
                                              deleteuser(item);
                                            },
                                          );
                                        }else{
                                          return Container();
                                        }
                                        return CustomNewListtile(
                                          path: item.image.toString(),
                                          title: item.title.toString(),
                                          subtitle: item.description,
                                          price: item.price.toString(),
                                          callback: () {
                                            context.read<DataBloc>().add(AddData(data: item));
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Detaildailydata()));
                                          },
                                          editcallback: () {
                                            context.read<EditUserBloc>().add(GetUserData(user: item));
                                            context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => Editdailyscreens(user: item),
                                              ),
                                            );
                                          },
                                          deletecallback: () {
                                            deleteuser(item);
                                          },
                                        );
                                      },
                                    );
                                  }),
                                  Divider(
                                    color: Theme.of(context).dividerColor.withOpacity(0.5),
                                    height: 25,
                                  ),
                                  ReusableRow(amount: totalPrice.toString())
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor, // Use primary color for FAB
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => Addscreens())); // Changed to push for better navigation flow
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Future deleteuser(DailyData user) {
    return user.delete();
  }
}

class CustomCard extends StatelessWidget {
  CustomCard({super.key, required this.child});

  Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Theme.of(context).brightness == Brightness.dark
      ? AppColors.textfielddarkmode
      : AppColors.textfieldlightmode, // Use cardColor for general cards
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: child,
    );
  }
}

class CustomDateCard extends StatelessWidget {
  CustomDateCard({super.key, required this.child});

  Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.secondary, // Use secondary color for date card for distinction
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: child,
    );
  }
}

class CustomNewListtile extends StatelessWidget {
  CustomNewListtile({
    super.key,
    required this.path,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.callback,
    required this.editcallback,
    required this.deletecallback,
  });

  String title;
  String subtitle;
  String price;
  String path;
  VoidCallback callback;
  VoidCallback deletecallback;
  VoidCallback editcallback;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      color: Theme.of(context).scaffoldBackgroundColor, // Use scaffold background for list tiles
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ListTile(
        onTap: () {
          callback();
        },
        leading: CircleAvatar(
          radius: 24,
          backgroundImage: FileImage(File(path)),
          onBackgroundImageError: (exception, stackTrace) {
            // Fallback to a default icon if image fails to load
            print('Error loading image: $exception');
          },
          child: path.isEmpty ? const Icon(Icons.image_not_supported, size: 24) : null,
        ),
        title: UiHelpers.Customtext(
            text: title,
            fontsize: 16,
            fontfamily: "bold",
            context: context),
        subtitle: UiHelpers.Customtext(
            text: "Rs: $price",
            fontsize: 12,
            fontfamily: "regular",
            context: context),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
                onPressed: () {
                  deletecallback();
                },
                icon: const Icon(Icons.delete, color: Colors.redAccent)),
            IconButton(
                onPressed: () {
                  editcallback();
                },
                icon: const Icon(Icons.edit, color: Colors.blueAccent))
          ],
        ),
      ),
    );
  }
}

class ReusableRow extends StatelessWidget {
  ReusableRow({super.key, required this.amount});

  String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UiHelpers.Customtext(
              text: "Total Amount:",
              fontsize: 15,
              fontfamily: "bold",
              context: context),
          UiHelpers.Customtext(
              text: "$amount PKR",
              fontsize: 15,
              fontfamily: "bold",
              context: context),
        ],
      ),
    );
  }
}



















//
//
// import 'dart:io';
//
// import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
// import 'package:expence_tracker_app/bloc/databloc/dataevent.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserbloc.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserevent.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserstates.dart';
// import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
// import 'package:expence_tracker_app/boxes/boxes.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart'; // Reusing your existing UiHelpers
// import 'package:expence_tracker_app/domain/constants/appcolors.dart'; // Reusing your existing AppColors
// import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/addscreens/addscreens.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/detailscreens/detaildailydata.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/drawerscreens.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/editdailyscreens.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive_flutter/adapters.dart';
//
// class Homescreens extends StatefulWidget {
//   const Homescreens({super.key});
//
//   @override
//   State<Homescreens> createState() => _HomescreensState();
// }
//
// class _HomescreensState extends State<Homescreens> {
//   final TextEditingController searchcontroller = TextEditingController();
//   late EditUserBloc _editUserBloc;
//
//   @override
//   void initState() {
//     super.initState();
//     _editUserBloc = EditUserBloc();
//     // Potentially load initial data if your DataBloc requires it
//     // context.read<DataBloc>().add(LoadInitialData()); // Example
//   }
//
//   @override
//   void dispose() {
//     searchcontroller.dispose();
//     _editUserBloc.close(); // Dispose the BLoC
//     super.dispose();
//   }
//
//   // Helper to show a simple confirmation dialog for delete
//   Future<void> _confirmDelete(DailyData user) async {
//     final bool? confirm = await showDialog<bool>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Delete Entry'),
//           content: Text('Are you sure you want to delete "${user.title}"?'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(false),
//               child: const Text('Cancel'),
//             ),
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(true),
//               style: TextButton.styleFrom(foregroundColor: Colors.red),
//               child: const Text('Delete'),
//             ),
//           ],
//         );
//       },
//     );
//
//     if (confirm == true) {
//       await user.delete();
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Entry deleted successfully!')),
//         );
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Determine theme-based colors for consistent design
//     final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final Color primaryTextColor = isDarkMode ? Colors.white : Colors.black87;
//     final Color secondaryTextColor = isDarkMode ? Colors.white70 : Colors.grey.shade600;
//     final Color cardBackgroundColor = isDarkMode ? AppColors.textfielddarkmode : Colors.white; // Brighter card for light mode
//     final Color listTileCardColor = isDarkMode ? AppColors.textfielddarkmode : AppColors.textfieldlightmode;
//     final Color accentColor = AppColors.buttonlightmode; // Use your app's accent color
//
//     return BlocProvider<EditUserBloc>.value( // Use .value for existing bloc
//       value: _editUserBloc,
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.transparent, // Transparent for modern look
//           elevation: 0, // No shadow
//           title: UiHelpers.Customtext(
//             text: "My Expenses", // More engaging title
//             fontsize: 24,
//             fontfamily: "bold",
//             context: context,
//             // color: primaryTextColor,
//           ),
//           centerTitle: true,
//           actions: [
//             IconButton(
//               onPressed: () {
//                 BlocProvider.of<ThemeCubit>(context).toggletheme();
//               },
//               icon: Icon(
//                 isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
//                 color: primaryTextColor,
//               ),
//             ),
//             const SizedBox(width: 8), // Spacing from edge
//           ],
//         ),
//         drawer: const Drawerscreens(),
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0), // Consistent horizontal padding
//           child: Column(
//             children: [
//               const SizedBox(height: 15),
//              UiHelpers.Customtextfield(hinttext: "Search",
//                  controller: searchcontroller,
//                  context: context,
//                  width: 380,
//                  preffixicon: Icon(CupertinoIcons.search),
//                  textinputtype: TextInputType.text),
//               const SizedBox(height: 20),
//
//               Expanded(
//                 child: ValueListenableBuilder(
//                   valueListenable: Boxes.getdailydata().listenable(),
//                   builder: (context, Box box, _) {
//                     final data = box.values.toList().cast<DailyData>();
//                     final groupedData = <String, List<DailyData>>{};
//
//                     // Group data by date
//                     for (var item in data) {
//                       final dateKey = "${item.dateTime.day}-${item.dateTime.month}-${item.dateTime.year}";
//                       if (groupedData.containsKey(dateKey)) {
//                         groupedData[dateKey]!.add(item);
//                       } else {
//                         groupedData[dateKey] = [item];
//                       }
//                     }
//
//                     // Sort groups by date, most recent first
//                     final sortedEntries = groupedData.entries.toList()
//                       ..sort((a, b) {
//                         // Parse date strings to DateTime for accurate comparison
//                         final dateA = DateTime.parse(
//                             a.key.split('-').reversed.join('-')); // Format 'YYYY-MM-DD'
//                         final dateB = DateTime.parse(
//                             b.key.split('-').reversed.join('-')); // Format 'YYYY-MM-DD'
//                         return dateB.compareTo(dateA); // Newest date first
//                       });
//
//                     if (data.isEmpty) {
//                       return Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             UiHelpers.Customimage(img: "daily.png", width: 180, height: 180), // Slightly smaller image
//                             const SizedBox(height: 20),
//                             UiHelpers.Customtext(
//                               text: "No expenses recorded yet!",
//                               fontsize: 18,
//                               fontfamily: "bold",
//                               context: context,
//                               // color: primaryTextColor,
//                             ),
//                             const SizedBox(height: 8),
//                             UiHelpers.Customtext(
//                               text: "Tap the '+' button to add your first expense.",
//                               fontsize: 14,
//                               context: context,
//                               // color: secondaryTextColor,
//                               // textAlign: TextAlign.center,
//                             ),
//                           ],
//                         ),
//                       );
//                     } else {
//                       return ListView.builder(
//                         itemCount: sortedEntries.length,
//                         itemBuilder: (context, index) {
//                           final entry = sortedEntries[index];
//                           final date = entry.key;
//                           final items = entry.value;
//                           double totalPrice = 0;
//                           for (var item in items) {
//                             totalPrice += double.tryParse(item.price.toString()) ?? 0;
//                           }
//                           return CustomExpenseGroupCard(
//                             cardColor: cardBackgroundColor,
//                             accentColor: accentColor,
//                             primaryTextColor: primaryTextColor,
//                             secondaryTextColor: secondaryTextColor,
//                             date: date,
//                             totalAmount: totalPrice.toStringAsFixed(2), // Format to 2 decimal places
//                             children: items.map((item) {
//                               return BlocBuilder<EditUserBloc, EditUserStates>(
//                                 builder: (context, state) {
//                                   return CustomExpenseListTile(
//                                     path: item.image.toString(),
//                                     title: item.title.toString(),
//                                     price: item.price.toString(),
//                                     listTileCardColor: listTileCardColor,
//                                     primaryTextColor: primaryTextColor,
//                                     secondaryTextColor: secondaryTextColor,
//                                     callback: () {
//                                       context.read<DataBloc>().add(AddData(data: item));
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(builder: (context) => Detaildailydata()),
//                                       );
//                                     },
//                                     editcallback: () {
//                                       context.read<EditUserBloc>().add(GetUserData(user: item));
//                                       context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => Editdailyscreens(user: item),
//                                         ),
//                                       );
//                                     },
//                                     deletecallback: () async {
//                                       await _confirmDelete(item);
//                                     },
//                                   );
//                                 },
//                               );
//                             }).toList(),
//                           );
//                         },
//                       );
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           backgroundColor: accentColor, // Use accent color for FAB
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => const Addscreens())); // Use push instead of pushReplacement for easier navigation
//           },
//           child: const Icon(Icons.add, color: Colors.white), // White icon for contrast
//         ),
//       ),
//     );
//   }
// }

//
// import 'dart:io';
//
// import 'package:expence_tracker_app/bloc/databloc/databloc.dart';
// import 'package:expence_tracker_app/bloc/databloc/dataevent.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserbloc.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserevent.dart';
// import 'package:expence_tracker_app/bloc/edituserbloc/edituserstates.dart';
// import 'package:expence_tracker_app/bloc/themebloc/themecubits.dart';
// import 'package:expence_tracker_app/boxes/boxes.dart';
// import 'package:expence_tracker_app/customwidgets/uihelpers.dart';
// import 'package:expence_tracker_app/domain/constants/appcolors.dart';
// import 'package:expence_tracker_app/models/hivemodel/dailydata/dailydata.dart';
// import 'package:expence_tracker_app/models/hivemodel/profilemodels.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/addscreens/addscreens.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/detailscreens/detaildailydata.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/drawerscreens.dart';
// import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/editdailyscreens.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/adapters.dart';
//
// class Homescreens extends StatefulWidget {
//   const Homescreens({super.key});
//
//   @override
//   State<Homescreens> createState() => _HomescreensState();
// }
//
// class _HomescreensState extends State<Homescreens> {
//   TextEditingController searchcontroller = TextEditingController();
//
//   late EditUserBloc _editUserBloc;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _editUserBloc = EditUserBloc();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//   create: (context) => _editUserBloc,
//   child: Scaffold(
//       appBar: AppBar(
//         actions: [
//           IconButton(onPressed: (){
//            BlocProvider.of<ThemeCubit>(context).toggletheme();
//           }, icon: Icon(Icons.dark_mode_outlined))
//         ],
//         title: UiHelpers.Customtext(text: "Home Screen",
//             fontsize: 20,
//             fontfamily: "bold",
//             context: context),
//         centerTitle: true,
//       ),
//       drawer: Drawerscreens(),
//       body:Center(
//         child: Column(
//           children: [
//             SizedBox(height: 15,),
//             UiHelpers.Customtextfield(hinttext: "Search",
//                 controller: searchcontroller,
//                 context: context,
//               preffixicon: Icon(Icons.search),
//               textinputtype: TextInputType.text,
//             ),
//
//             SizedBox(height: 20,),
//
//             Expanded(
//               child: ValueListenableBuilder(
//                   valueListenable: Boxes.getdailydata().listenable(),
//                   builder: (context,Box box,_){
//                     final data = box.values.toList().cast<DailyData>();
//                     final groupedData = <String, List<DailyData>>{};
//
//                     for (var item in data) {
//                       final dateKey = "${item.dateTime.day}-${item.dateTime.month}-${item.dateTime.year}";
//
//                       if (groupedData.containsKey(dateKey)) {
//                         groupedData[dateKey]!.add(item);
//                       } else {
//                         groupedData[dateKey] = [item];
//                       }
//                     }
//                     if(data.isEmpty){
//                       return Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             UiHelpers.Customimage(img: "daily.png",width: 200,height: 200),
//                             UiHelpers.Customtext(text: "Add Your Daily Data",
//                                 fontsize: 16,
//                                 fontfamily: "bold",
//                                 context: context)
//                           ],
//                         ),
//                       );
//                     }else{
//                       return ListView(
//                           children: groupedData.entries.map((entry) {
//                             final date = entry.key;
//                             final items = entry.value;
//                             double totalPrice = 0;
//                             for (var item in items) {
//                               totalPrice += double.tryParse(item.price.toString()) ?? 0;
//                             }
//                             return CustomCard(
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                                               children: [
//                                   CustomDateCard(
//                                       child:Padding(padding: EdgeInsets.all(12),
//                                       child:  UiHelpers.Customtext(
//                                           text: date.toString(),
//                                           fontsize: 20,
//                                           fontfamily: "bold",
//                                           context: context),
//                                       )),
//
//                                   SizedBox(height: 15,),
//                                                                ...items.map((item){
//                                    return BlocBuilder<EditUserBloc, EditUserStates>(
//                                       builder: (context, state) {
//                                         return CustomNewListtile(
//                                        path: item.image.toString(),
//                                        title: item.title.toString(),
//                                        subtitle: item.description,
//                                        price: item.price.toString(),
//                                        callback: (){
//                                          context.read<DataBloc>().add(AddData(data: item));
//                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Detaildailydata()));
//                                        },
//                                           editcallback: () {
//                                             context.read<EditUserBloc>().add(GetUserData(user: item)); // ✅ Correct
//                                             context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
//                                             Navigator.pushReplacement(
//                                               context,
//                                               MaterialPageRoute(
//                                                 builder: (context) => Editdailyscreens(user: item), // ✅ Step 2 me banayenge
//                                               ),
//                                             );
//                                           },
//                                      deletecallback: (){
//                                          deleteuser(item);
//                                      },
//                                    );
//                 },
//               );
//                                                                }),
//                                                                 Divider(
//                                                                   color: Theme.of(context).brightness == Brightness.dark?
//                                                                   AppColors.scaffoldlightmode
//                                                                   : AppColors.scaffoldlightmode,
//                                                                 ),
//                                                                 ReusableRow(amount: totalPrice.toString())
//
//                                                               ],
//                                                             ),
//
//                                 ));
//                           }).toList(),
//                       );
//
//                     }
//                   }),
//             )
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: AppColors.buttonlightmode,
//         onPressed: (){
//           Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Addscreens()));
//         },
//       child: Icon(Icons.add),),
//     ),
// );
//   }
//
//   Future deleteuser(DailyData user){
//     return user.delete();
//   }
//
// }
//
// class CustomCard extends StatelessWidget {
//    CustomCard({super.key,required this.child});
//
//   Widget child;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//       color: Theme.of(context).brightness == Brightness.light
//       ? Colors.lightBlueAccent.shade100.withOpacity(0.6)
//       :Colors.lightBlueAccent.shade100.withOpacity(0.4),
//       elevation: 10,
//       child: child,
//     );
//   }
// }
//
// class CustomDateCard extends StatelessWidget {
//    CustomDateCard({super.key,required this.child});
//
//   Widget child;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Theme.of(context).brightness == Brightness.light
//           ? AppColors.buttonlightmode
//           : AppColors.buttonlightmode,
//       elevation: 10,
//       child: child,
//
//     );
//   }
// }
//
// class CustomNewListtile extends StatelessWidget {
//    CustomNewListtile({
//      super.key,
//      required this.path,
//      required this.title,
//      required this.subtitle,
//      required this.price,
//      required this.callback,
//      required this.editcallback,
//      required this.deletecallback
//    });
//
//    String title;
//    String subtitle;
//    String price;
//    String path;
//    VoidCallback callback;
//    VoidCallback deletecallback;
//    VoidCallback editcallback;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 10,
//       color: Theme.of(context).brightness == Brightness.light
//           ? AppColors.textfieldlightmode
//           : AppColors.scaffolddarkmode,
//       child:ListTile(
//         onTap: (){callback();},
//         leading: CircleAvatar(
//           backgroundImage: FileImage(File(path)),
//
//         ),
//         title: UiHelpers.Customtext(text: title,
//             fontsize: 20,
//             fontfamily: "bold",
//             context: context),
//         subtitle: UiHelpers.Customtext(text: "Rs:${price}",
//             fontsize: 10,
//             fontfamily: "bold",
//             context: context),
//         trailing: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             IconButton(onPressed: (){deletecallback();}, icon: Icon(Icons.delete)),
//             IconButton(onPressed: (){editcallback();}, icon: Icon(Icons.edit))
//           ],
//         )
//       ) ,
//     );
//   }
// }
//
//
// class ReusableRow extends StatelessWidget {
//    ReusableRow({super.key,required this.amount});
//
//   String amount;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           UiHelpers.Customtext(text: "Total Amount => ",
//               fontsize: 15,
//               fontfamily: "bold",
//               context: context),
//           UiHelpers.Customtext(text:"${amount}PKR",
//               fontsize: 15,
//               fontfamily: "bold",
//               context: context),
//         ],
//       ),
//     );
//   }
// }
//
//
//
// /// A custom card to group expenses by date.
// class CustomExpenseGroupCard extends StatelessWidget {
//   final Widget child;
//   final String date;
//   final String totalAmount;
//   final List<Widget> children;
//   final Color cardColor;
//   final Color accentColor;
//   final Color primaryTextColor;
//   final Color secondaryTextColor;
//
//   const CustomExpenseGroupCard({
//     super.key,
//     required this.date,
//     required this.totalAmount,
//     required this.children,
//     required this.cardColor,
//     required this.accentColor,
//     required this.primaryTextColor,
//     required this.secondaryTextColor,
//   }) : child = const SizedBox.shrink(); // Child is not used, children is used instead
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), // Adjust margin
//       color: cardColor,
//       elevation: 4, // Subtle shadow for depth
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16), // More rounded corners
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0), // Overall padding for the card content
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start, // Align text to start
//           children: [
//             // Date Header
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: accentColor, // Highlight date with accent color
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: UiHelpers.Customtext(
//                 text: date,
//                 fontsize: 18,
//                 fontfamily: "bold",
//                 context: context,
//                 // color: Colors.white, // White text on accent background
//               ),
//             ),
//             const SizedBox(height: 15),
//
//             // List of individual expenses
//             ...children,
//
//             const Divider(height: 30), // More vertical space for divider
//
//             // Total amount row
//             ReusableTotalRow(
//               amount: totalAmount,
//               primaryTextColor: primaryTextColor,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// A custom ListTile for individual expense items.
// class CustomExpenseListTile extends StatelessWidget {
//   final String title;
//   final String price;
//   final String path;
//   final VoidCallback callback;
//   final VoidCallback deletecallback;
//   final VoidCallback editcallback;
//   final Color listTileCardColor;
//   final Color primaryTextColor;
//   final Color secondaryTextColor;
//
//   const CustomExpenseListTile({
//     super.key,
//     required this.path,
//     required this.title,
//     required this.price,
//     required this.callback,
//     required this.editcallback,
//     required this.deletecallback,
//     required this.listTileCardColor,
//     required this.primaryTextColor,
//     required this.secondaryTextColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2, // Less elevation than the group card
//       color: listTileCardColor,
//       margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0), // Slight vertical margin
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12), // Rounded corners
//       ),
//       child: InkWell( // Use InkWell for better tap feedback
//         onTap: callback,
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 radius: 28, // Slightly larger avatar
//                 backgroundColor: secondaryTextColor.withOpacity(0.1), // Subtle background
//                 backgroundImage: File(path).existsSync() ? FileImage(File(path)) : null,
//                 child: !File(path).existsSync()
//                     ? Icon(Icons.image_not_supported, color: secondaryTextColor, size: 30) // Placeholder
//                     : null,
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     UiHelpers.Customtext(
//                       text: title,
//                       fontsize: 18, // Adjusted font size
//                       fontfamily: "bold",
//                       context: context,
//                       // color: primaryTextColor,
//                     ),
//                     const SizedBox(height: 4),
//                     UiHelpers.Customtext(
//                       text: "PKR $price", // Currency symbol for clarity
//                       fontsize: 14, // Adjusted font size
//                       fontfamily: "medium", // Use medium for price for distinction
//                       context: context,
//                       // color: secondaryTextColor,
//                     ),
//                   ],
//                 ),
//               ),
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     onPressed: deletecallback,
//                     icon: Icon(Icons.delete_outline, color: Colors.red.shade400), // Red for delete
//                     tooltip: "Delete expense",
//                   ),
//                   IconButton(
//                     onPressed: editcallback,
//                     icon: Icon(Icons.edit_outlined, color: Theme.of(context).primaryColor), // Primary color for edit
//                     tooltip: "Edit expense",
//                   ),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// A reusable row for displaying total amount.
// class ReusableTotalRow extends StatelessWidget {
//   final String amount;
//   final Color primaryTextColor;
//
//   const ReusableTotalRow({
//     super.key,
//     required this.amount,
//     required this.primaryTextColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0), // Refined padding
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           UiHelpers.Customtext(
//             text: "Total for the day:", // More descriptive text
//             fontsize: 16,
//             fontfamily: "bold",
//             context: context,
//             // color: primaryTextColor,
//           ),
//           UiHelpers.Customtext(
//             text: "PKR ${amount}", // Currency symbol
//             fontsize: 18, // Slightly larger for total
//             fontfamily: "bold",
//             context: context,
//             // color: primaryTextColor,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
//
//
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //




