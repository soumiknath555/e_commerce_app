import 'package:ecomarce_app/ui/dashboard/cart_page.dart';
import 'package:ecomarce_app/ui/dashboard/home_page.dart';
import 'package:ecomarce_app/ui/dashboard/setting_page.dart';
import 'package:ecomarce_app/ui/dashboard/which_list.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {


  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int selecteddPageIndex = 0 ;
  List<Widget> navePage = [

    HomePage(),
    CartPage(),
    WhichList(),
    SettingPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navePage[selecteddPageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selecteddPageIndex,
        onTap: (index){
          selecteddPageIndex = index ;
          setState(() {

          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,

        items:  [

          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "List"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),


    );
  }
}
