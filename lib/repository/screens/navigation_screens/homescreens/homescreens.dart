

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
    // TODO: implement initState
    super.initState();
    _editUserBloc = EditUserBloc();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => _editUserBloc,
  child: Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
           BlocProvider.of<ThemeCubit>(context).toggletheme();
          }, icon: Icon(Icons.dark_mode_outlined))
        ],
        title: UiHelpers.Customtext(text: "Home Screen",
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        centerTitle: true,
      ),
      drawer: Drawerscreens(),
      body:Center(
        child: Column(
          children: [
            SizedBox(height: 15,),
            UiHelpers.Customtextfield(hinttext: "Search",
                controller: searchcontroller,
                context: context,
              preffixicon: Icon(Icons.search),
              textinputtype: TextInputType.text,
            ),

            SizedBox(height: 20,),

            Expanded(
              child: ValueListenableBuilder(
                  valueListenable: Boxes.getdailydata().listenable(),
                  builder: (context,Box box,_){
                    final data = box.values.toList().cast<DailyData>();
                    final groupedData = <String, List<DailyData>>{};

                    for (var item in data) {
                      final dateKey = "${item.dateTime.day}-${item.dateTime.month}-${item.dateTime.year}";

                      if (groupedData.containsKey(dateKey)) {
                        groupedData[dateKey]!.add(item);
                      } else {
                        groupedData[dateKey] = [item];
                      }
                    }
                    if(data.isEmpty){
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            UiHelpers.Customimage(img: "daily.png",width: 200,height: 200),
                            UiHelpers.Customtext(text: "Add Your Daily Data",
                                fontsize: 16,
                                fontfamily: "bold",
                                context: context)
                          ],
                        ),
                      );
                    }else{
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
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                  CustomDateCard(
                                      child:Padding(padding: EdgeInsets.all(12),
                                      child:  UiHelpers.Customtext(
                                          text: date.toString(),
                                          fontsize: 20,
                                          fontfamily: "bold",
                                          context: context),
                                      )),

                                  SizedBox(height: 15,),
                                                               ...items.map((item){
                                   return BlocBuilder<EditUserBloc, EditUserStates>(
                                      builder: (context, state) {
                                        return CustomNewListtile(
                                       path: item.image.toString(),
                                       title: item.title.toString(),
                                       subtitle: item.description,
                                       price: item.price.toString(),
                                       callback: (){
                                         context.read<DataBloc>().add(AddData(data: item));
                                         Navigator.push(context, MaterialPageRoute(builder: (context)=>Detaildailydata()));
                                       },
                                          editcallback: () {
                                            context.read<EditUserBloc>().add(GetUserData(user: item)); // ✅ Correct
                                            context.read<EditUserBloc>().add(EditDateTime(dateTime: item.dateTime));
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => Editdailyscreens(user: item), // ✅ Step 2 me banayenge
                                              ),
                                            );
                                          },
                                     deletecallback: (){
                                         deleteuser(item);
                                     },
                                   );
                },
              );
                                                               }),
                                                                Divider(
                                                                  color: Theme.of(context).brightness == Brightness.dark?
                                                                  AppColors.scaffoldlightmode
                                                                  : AppColors.scaffoldlightmode,
                                                                ),
                                                                ReusableRow(amount: totalPrice.toString())

                                                              ],
                                                            ),

                                ));
                          }).toList(),
                      );

                    }
                  }),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.buttonlightmode,
        onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Addscreens()));
        },
      child: Icon(Icons.add),),
    ),
);
  }

  Future deleteuser(DailyData user){
    return user.delete();
  }

}

class CustomCard extends StatelessWidget {
   CustomCard({super.key,required this.child});

  Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      color: Theme.of(context).brightness == Brightness.light
      ? Colors.lightBlueAccent.shade100.withOpacity(0.6)
      :Colors.lightBlueAccent.shade100.withOpacity(0.4),
      elevation: 10,
      child: child,
    );
  }
}

class CustomDateCard extends StatelessWidget {
   CustomDateCard({super.key,required this.child});

  Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).brightness == Brightness.light
          ? AppColors.buttonlightmode
          : AppColors.buttonlightmode,
      elevation: 10,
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
     required this.deletecallback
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
      elevation: 10,
      color: Theme.of(context).brightness == Brightness.light
          ? AppColors.textfieldlightmode
          : AppColors.scaffolddarkmode,
      child:ListTile(
        onTap: (){callback();},
        leading: CircleAvatar(
          backgroundImage: FileImage(File(path)),

        ),
        title: UiHelpers.Customtext(text: title,
            fontsize: 20,
            fontfamily: "bold",
            context: context),
        subtitle: UiHelpers.Customtext(text: "Rs:${price}",
            fontsize: 10,
            fontfamily: "bold",
            context: context),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: (){deletecallback();}, icon: Icon(Icons.delete)),
            IconButton(onPressed: (){editcallback();}, icon: Icon(Icons.edit))
          ],
        )
      ) ,
    );
  }
}


class ReusableRow extends StatelessWidget {
   ReusableRow({super.key,required this.amount});

  String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UiHelpers.Customtext(text: "Total Amount => ",
              fontsize: 15,
              fontfamily: "bold",
              context: context),
          UiHelpers.Customtext(text:"${amount}PKR",
              fontsize: 15,
              fontfamily: "bold",
              context: context),
        ],
      ),
    );
  }
}




