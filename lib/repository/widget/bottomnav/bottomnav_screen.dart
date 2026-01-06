import 'package:blinkit_app/repository/widget/uihelper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/Cart/cartscreen.dart';
import '../screens/Category/categoryscreen.dart';
import '../screens/Home/homescreen.dart';
import '../screens/Print/printscreen.dart';

class BottomnavScreen extends StatefulWidget{
  @override
  State<BottomnavScreen> createState() => _BottomnavScreenState();
}

class _BottomnavScreenState extends State<BottomnavScreen> {
  int currentindex = 0;
  List<Widget>pages=[
    Homescreen(),
    Categoryscreen(),
    Cartscreen(),
    Printscreen()
  ];
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: IndexedStack(
       index: currentindex,
       children: pages,
     ),

     bottomNavigationBar: BottomNavigationBar(
         type: BottomNavigationBarType.fixed,currentIndex: currentindex,onTap: (index){
           setState(() {
             currentindex=index;
           });
     },
         items: [
       BottomNavigationBarItem(icon: Uihelper.CustomImage(img: "home 1.png",),label: "Home"),
       BottomNavigationBarItem(icon: Uihelper.CustomImage(img: "category 1.png"),label: "Category"),
       BottomNavigationBarItem(icon: Uihelper.CustomImage(img: "shopping-bag 1.png"),label: "Cart"),
       BottomNavigationBarItem(icon: Uihelper.CustomImage(img: "printer 1.png"),label: "Printer")
     ]),
   );
  }
}