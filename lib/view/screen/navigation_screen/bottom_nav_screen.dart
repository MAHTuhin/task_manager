import 'package:flutter/material.dart';

import '../../../utils/style.dart';
import '../add_screen/add_screen.dart';
import '../home_screen/home_screen.dart';
import '../profile/profile_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pageview = <Widget>[
    MyTasksPage(),
    AddTaskPage(),
    Profile_Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _pageview.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        height: 64,
        width: double.infinity,
        //padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 20, color: Colors.black12)],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: BottomNavigationBar(
          elevation: 500,
          showSelectedLabels: false,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home',),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
          currentIndex: _selectedIndex,
         // selectedFontSize: 20,
         selectedIconTheme: IconThemeData(color:colorGreen, size: 30,
           shadows: [
           BoxShadow(
            color: Colors.grey,
             spreadRadius: 8,
             blurRadius: 10,
             offset: Offset(1, 2), // changes position of shadow
           ),
         ], ),
          backgroundColor: Colors.transparent,
          selectedItemColor: Colors.green,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,),
          mouseCursor: SystemMouseCursors.grab,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
