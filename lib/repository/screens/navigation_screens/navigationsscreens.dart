import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/addscreens/addscreens.dart'; // Consider if this is needed if 'Add' is a FAB
import 'package:expence_tracker_app/repository/screens/navigation_screens/favoritescreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/homescreens/homescreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/personalmodeapp/personalmodescreen.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/profilescreens/profilescreens.dart';
import 'package:expence_tracker_app/repository/screens/navigation_screens/settingscreens/settingscreens.dart';
import 'package:flutter/material.dart';

class Navigationsscreens extends StatefulWidget {
  const Navigationsscreens({super.key});

  @override
  State<Navigationsscreens> createState() => _NavigationsscreensState();
}

class _NavigationsscreensState extends State<Navigationsscreens> {
  int _currentIndex = 1; // Keep track of the selected index

  final List<Widget> _screens = [
    const Settingscreens(),
    const Homescreens(),
    const Personalmodescreen(),
    const Profilescreens(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).brightness == Brightness.dark
        ? AppColors.textfielddarkmode
        : AppColors.textfieldlightmode,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin_outlined), // Changed icon for better clarity
            label: 'Personal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}