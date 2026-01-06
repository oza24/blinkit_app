import 'dart:async';

import 'package:blinkit_app/repository/widget/screens/splash/login/login.dart';
import 'package:blinkit_app/repository/widget/uihelper.dart';
import 'package:flutter/material.dart';

import '../../../../domain/constaints/appcolors.dart';

class SplashScreen extends StatefulWidget{
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldbackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Uihelper.CustomImage(img: "blinkit 2@3x.png")
        ],),

      ),
    );
  }
}