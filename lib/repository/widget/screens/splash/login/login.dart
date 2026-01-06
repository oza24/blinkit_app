import 'package:blinkit_app/repository/widget/uihelper.dart';
import 'package:flutter/material.dart';

import '../../../bottomnav/bottomnav_screen.dart';

class Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Uihelper.CustomImage(img: "img.png"),
              const SizedBox(height: 30),
              Uihelper.CustomImage(img: "image 10.png"),
              const SizedBox(height: 5),
              Uihelper.CustomText(
                text: "India’s last minute app",
                color: const Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 20,
                fontfamily: "bold",
              ),
              const SizedBox(height: 20),

              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Container(
                  width: 350,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Uihelper.CustomText(
                        text: "Sujal",
                        color: const Color(0XFF000000),
                        fontweight: FontWeight.w500,
                        fontsize: 14,
                      ),
                      const SizedBox(height: 10),
                      Uihelper.CustomText(
                        text: "782765893",
                        color: const Color(0XFF9C9C9C),
                        fontweight: FontWeight.bold,
                        fontsize: 14,
                        fontfamily: "bold",
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        height: 48,
                        width: 295,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BottomnavScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0XffE23744),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Uihelper.CustomText(
                                text: "Login with",
                                color: const Color(0XFFFFFFFF),
                                fontweight: FontWeight.bold,
                                fontsize: 14,
                              ),
                              const SizedBox(width: 6),
                              Uihelper.CustomImage(img: "img_2.png"),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      Uihelper.CustomText(
                        text:
                        "Access your Saved Address from Zomato Automatically",
                        color: const Color(0XFF9C9C9C),
                        fontweight: FontWeight.normal,
                        fontsize: 10,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),
                      Uihelper.CustomText(
                        text: "OR Login WIth Phone Number",
                        color: const Color(0Xff269237),
                        fontweight: FontWeight.normal,
                        fontsize: 14,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
