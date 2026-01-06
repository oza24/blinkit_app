import 'package:flutter/material.dart';

import '../../uihelper.dart';

class Categoryscreen extends StatelessWidget {
  var grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables & \nFruits"},
    {"img": "image 42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image 43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image_Dairy_bread_milk.png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image_biscuits.png", "text": "Biscuits & \nBakery"},
  ];

  var secondgrocerykitchen = [
    {"img": "image 21.png", "text": "Dry Fruits & \nCereals"},
    {"img": "image 22.png", "text": "Kitchen & \nAppliances"},
    {"img": "image 23.png", "text": "Tea & \nCoffees"},
    {"img": "image 24.png", "text": "Ice Creams & \nmuch more"},
    {"img": "image 25.png", "text": "Noodles & \nPacket Food"},
  ];

  var SnacksDrinks = [
    {"img": "image 31.png", "text": "Chips & \nNamkeens"},
    {"img": "image 32.png", "text": "Sweets & \nChocalates"},
    {"img": "image 33.png", "text": "Drinks & \nJuices"},
    {"img": "image 34.png", "text": "Sauces & \nSpreads"},
    {"img": "image 35.png", "text": "Beauty & \nCosmetics"},
  ];

  var HouseholdEssentials = [
    {"img": "image 36.png", "text": "Dry Fruits & \nCereals"},
    {"img": "image 37.png", "text": "Kitchen & \nAppliances"},
    {"img": "image 38.png", "text": "Tea & \nCoffees"},
    {"img": "image 39.png", "text": "Ice Creams & \nmuch more"},
    {"img": "image 40.png", "text": "Noodles & \nPacket Food"},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

        SizedBox(
        height: 190,
        child: Stack(
          children: [
            // 🔹 Yellow Header
            Container(
              height: 190,
              width: double.infinity,
              color: Colors.yellow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  // 🔹 Title + Profile Icon
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Uihelper.CustomText(
                                text: "Blinkit in",
                                color: Colors.black,
                                fontweight: FontWeight.bold,
                                fontsize: 12,
                              ),
                              Uihelper.CustomText(
                                text: "16 minutes",
                                color: Colors.black,
                                fontweight: FontWeight.bold,
                                fontsize: 20,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, size: 20),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 6),

                  // 🔹 Location Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Uihelper.CustomText(
                          text: "HOME",
                          color: Colors.black,
                          fontweight: FontWeight.bold,
                          fontsize: 12,
                        ),
                        const SizedBox(width: 6),
                        Uihelper.CustomText(
                          text: "-",
                          color: Colors.black,
                          fontweight: FontWeight.bold,
                          fontsize: 12,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Uihelper.CustomText(
                                text: "Sujal Dave, Ratanada, Jodhpur (Raj)",
                                color: Colors.black,
                                fontweight: FontWeight.normal,
                                fontsize: 12,
                              ),
                              const SizedBox(width: 2),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Search Bar (Floating)
            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Search "ice-cream"',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Icon(Icons.mic, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),


      Expanded(

       child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),



            // ================= BODY CONTENT =================
            sectiontitle("Grocery & Kitchen"),
            horizontallist(grocerykitchen),

            horizontallist(secondgrocerykitchen),

            SizedBox(height: 7,),


            sectiontitle("Snacks & Drinks"),
            horizontallist(SnacksDrinks),

            SizedBox(height: 7,),

            sectiontitle("Household Essentials"),
            horizontallist(HouseholdEssentials),

            SizedBox(height: 30,)
          ],
        )
      ),
      ),
      ]
    )
    );
  }


  Widget sectiontitle(String title)
  {
    return Padding(
      padding: const EdgeInsets.only(left:20,bottom: 20,top: 1),
      child: Uihelper.CustomText(text: title, color: Colors.black, fontweight: FontWeight.bold, fontsize: 14),
    );
  }


  Widget horizontallist(List<Map<String,String>>data)
  {
    return SizedBox(
      height: 130,
      child:  Padding(
        padding: const EdgeInsets.only(left: 20),
        child: ListView.builder(
          itemBuilder: (context, index) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Container(
                    height: 78,
                    width: 71,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xffD9EBEB),
                    ),

                    child: Uihelper.CustomImage(
                      img: data[index]["img"]!,
                    ),
                  ),
                ),
                Uihelper.CustomText(
                  text: data[index]["text"]!,
                  color: Color(0xff000000),
                  fontweight: FontWeight.normal,
                  fontsize: 13,
                ),
              ],
            );
          },
          itemCount: data.length,
          scrollDirection: Axis.horizontal,
        ),
      ),

    );
  }

}
