import 'package:flutter/material.dart';
import 'package:blinkit_app/repository/widget/uihelper.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final List<Map<String, String>> groceryKitchen = [
    {"img": "image 41.png", "text": "Vegetables &\nFruits"},
    {"img": "image 42.png", "text": "Atta, Dal &\nRice"},
    {"img": "image 43.png", "text": "Oil, Ghee &\nMasala"},
    {"img": "image_Dairy_bread_milk.png", "text": "Dairy, Bread &\nMilk"},
    {"img": "image_biscuits.png", "text": "Biscuits &\nBakery"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: Column(
          children: [
            _headerSection(),
            Divider(height: 2,),

            Expanded(
              child:SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _diwaliBanner(),
                    const SizedBox(height: 20),
                    _bestSellerSection(),
                    const SizedBox(height: 5),
                    _categorySection("Grocery & Kitchen", groceryKitchen),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            )
          ],
        )

    );
  }

  // ================= HEADER =================
  Widget _headerSection() {
    return SizedBox(
      height: 190,
      child: Stack(
        children: [
          Container(
            color: Colors.red,
            padding: const EdgeInsets.only(top: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headerTop(),
                const SizedBox(height: 6),
                _locationRow(),
              ],
            ),
          ),
          _searchBar(),
        ],
      ),
    );
  }

  Widget _headerTop() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Uihelper.CustomText(
                  text: "Blinkit in",
                  fontsize: 12,
                  fontweight: FontWeight.bold,
                  color: Colors.white,
                ),
                Uihelper.CustomText(
                  text: "16 minutes",
                  fontsize: 20,
                  fontweight: FontWeight.bold,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _locationRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Uihelper.CustomText(
            text: "HOME - ",
            fontsize: 12,
            fontweight: FontWeight.bold,
            color: Colors.white,
          ),

          Uihelper.CustomText(
            text: "Sujal Dave, Ratanada, Jodhpur (Raj)",
            fontsize: 12,
            fontweight: FontWeight.normal,
            color: Colors.white,
          ),

          SizedBox(width: 2,),
          const Icon(Icons.keyboard_arrow_down, color: Colors.white),
        ],
      ),
    );
  }

  Widget _searchBar() {
    return Positioned(
      left: 16,
      right: 16,
      bottom: 20,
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
    );
  }

  // ================= DIWALI BANNER =================
  Widget _diwaliBanner() {
    return Container(
      color: Colors.red,
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Uihelper.CustomText(
            text: "Mega Diwali Sale",
            fontsize: 26,
            fontweight: FontWeight.bold,
            color: Colors.white,
            fontfamily: "PT Serif",
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                DiwaliItem(title: "Lights,\nDiyas & Candles", image: "image 50.png"),
                DiwaliItem(title: "Diwali\nGifts", image: "image 51.png"),
                DiwaliItem(title: "Appliances\n& Gadgets", image: "image 52.png"),
                DiwaliItem(title: "Home\n& Living", image: "image 53.png"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= BEST SELLER =================
  Widget _bestSellerSection() {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 3,
        itemBuilder: (context, index) => _productCard(index),
      ),
    );
  }

  Widget _productCard(int index) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Uihelper.CustomImage(
              img: index == 0
                  ? "image 54.png"
                  : index == 1
                  ? "image 57.png"
                  : "bikaji_bhujia.png",
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Uihelper.CustomText(
            text: index == 0
                ? "Golden Glass\nWooden Lid Candle"
                : index == 1
                ? "Royal Gulab Jamun\nBy Bikano"
                : "Bikaji Bhujia",
            fontsize: 15,
            fontweight: FontWeight.bold,
            color: Colors.black,
          ),
          const SizedBox(height: 6),
          Spacer(flex: 2,),
          Row(
            children:[
              Uihelper.CustomImage(img: "timer 1.png",height: 18,width: 18,),
              SizedBox(width: 4),
              Text("16 MINS", style: TextStyle(fontSize: 15, color: Colors.grey)),
            ],
          ),

          Spacer(flex: 2,),
          const Text(
            "₹ 79",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ================= CATEGORY =================
  Widget _categorySection(String title, List<Map<String, String>> data) {
    return Container(
      color: const Color(0xffF5F5F5),
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 12),
            child: Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 15),
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      height: 78,
                      width: 71,
                      decoration: BoxDecoration(
                        color: const Color(0xffD9EBEB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.hardEdge, // keeps rounded corners
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Transform.scale(
                            scale:1,
                            child: Uihelper.CustomImage(
                              img: data[index]["img"]!,
                              height: 60,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),


                    SizedBox(
                      width: 80,
                      child: Text(
                        data[index]["text"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= DIWALI ITEM =================
class DiwaliItem extends StatelessWidget {
  final String title;
  final String image;

  const DiwaliItem({super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Uihelper.CustomImage(img: image, fit: BoxFit.contain),
          ),
        ],
      ),
    );
  }
}
