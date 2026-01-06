import 'package:blinkit_app/repository/widget/uihelper.dart';
import 'package:flutter/material.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ================= HEADER + SEARCH =================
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

          // ================= BODY CONTENT =================
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // 🔹 Empty Cart Section
                  Uihelper.CustomImage(img: "img_1.png", height: 140),
                  const SizedBox(height: 20),
                  Uihelper.CustomText(
                    text: "Reordering will be easy",
                    color: Colors.black,
                    fontweight: FontWeight.bold,
                    fontsize: 16,
                  ),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),

                    child: Uihelper.CustomText(
                      text:
                          "Items you order will show up here so you can buy them again easily.",
                      color: Colors.black,
                      fontweight: FontWeight.normal,
                      fontsize: 10,
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 🔹 Best Seller Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Uihelper.CustomText(
                          text: "Best Seller",
                          color: Colors.black,
                          fontweight: FontWeight.bold,
                          fontsize: 16,
                        ),
                        const SizedBox(height: 12),

                        SizedBox(
                          height: 260,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 3,
                            itemBuilder: (context, index) {
                              return Container(
                                width: 140,
                                margin: const EdgeInsets.only(right: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // IMAGE + ADD BUTTON
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Uihelper.CustomImage(
                                            img: index == 0
                                                ? "image 45.png"
                                                : index == 1
                                                ? "image 44.png"
                                                : "image 46.png",
                                            height: 140,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: -10,
                                          right: 8,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(
                                                color: const Color(0xff27AF34),
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Uihelper.CustomText(
                                              text: "ADD",
                                              fontsize: 10,
                                              color: const Color(0xff27AF34),
                                              fontweight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 14),


                                    Uihelper.CustomText(
                                      text: index == 0
                                          ? "Amul Taaza Toned\nFresh Milk"
                                          : index == 1
                                          ? "Potato (Aloo)"
                                          : "Hybrid Tomato",
                                      fontsize: 13,
                                      fontweight: FontWeight.w500,
                                      color: Colors.black,
                                      maxLines: 2,
                                    ),

                                    const SizedBox(height: 6),
                                    Spacer(flex: 2,),


                                    Row(
                                      children: [
                                        Uihelper.CustomImage(
                                          img: "timer 1.png",
                                          height: 18,
                                          width: 18,
                                        ),
                                        const SizedBox(width: 4),
                                        Uihelper.CustomText(
                                          text: "16 MINS",
                                          fontsize: 18,
                                          color: const Color(0xff9C9C9C),
                                          fontweight: FontWeight.normal,
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 7),

                                    const Spacer(flex: 2,),

                                    Uihelper.CustomText(
                                      text: "₹ 27",
                                      fontsize: 19,
                                      fontweight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),



                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:elder_care/repository/widget/uihelper.dart';
//
// class Cartscreen extends StatelessWidget {
//   const Cartscreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // ================= HEADER =================
//           SizedBox(
//             height: 190,
//             child: Stack(
//               children: [
//                 Container(
//                   height: 190,
//                   width: double.infinity,
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFFEDC6A),
//                     borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(18),
//                       bottomRight: Radius.circular(18),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 28),
//
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Uihelper.CustomText(
//                                     text: "Blinkit in",
//                                     fontweight: FontWeight.bold,
//                                     fontsize: 12,
//                                     color: Colors.black,
//                                   ),
//                                   Uihelper.CustomText(
//                                     text: "16 minutes",
//                                     fontweight: FontWeight.bold,
//                                     fontsize: 20,
//                                     color: Colors.black,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               height: 36,
//                               width: 36,
//                               decoration: const BoxDecoration(
//                                 color: Colors.white,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Icon(Icons.person, size: 20),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 6),
//
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Row(
//                           children: [
//                             Uihelper.CustomText(
//                               text: "HOME",
//                               fontweight: FontWeight.bold,
//                               fontsize: 12,
//                               color: Colors.black,
//                             ),
//                             const SizedBox(width: 6),
//                             Uihelper.CustomText(text: "-", fontsize: 12,color: Colors.black,fontweight: FontWeight.normal),
//                             const SizedBox(width: 6),
//                             Flexible(
//                               child: Uihelper.CustomText(
//                                 text:
//                                 "Sujal Dave, Ratanada, Jodhpur (Raj)",
//                                 fontsize: 12,
//                                 color: Colors.black,
//                                 fontweight: FontWeight.normal,
//                               ),
//                             ),
//                             const Icon(Icons.keyboard_arrow_down, size: 18),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // ================= SEARCH BAR =================
//                 Positioned(
//                   left: 16,
//                   right: 16,
//                   bottom: 18,
//                   child: Container(
//                     height: 46,
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.black26,
//                           blurRadius: 6,
//                           offset: Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: const [
//                         Icon(Icons.search, color: Colors.grey),
//                         SizedBox(width: 8),
//                         Expanded(
//                           child: Text(
//                             'Search "ice-cream"',
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                         ),
//                         Icon(Icons.mic, color: Colors.grey),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // ================= BODY =================
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 30),
//
//                   // EMPTY CART
//                   Uihelper.CustomImage(
//                     img: "img_1.png",
//                     height: 140,
//                   ),
//                   const SizedBox(height: 20),
//
//                   Uihelper.CustomText(
//                     text: "Reordering will be easy",
//                     fontweight: FontWeight.bold,
//                     fontsize: 16,
//                     color: Colors.black,
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 40),
//                     child: Uihelper.CustomText(
//                       text:
//                       "Items you order will show up here so you can buy them again easily.",
//                       fontsize: 11,
//                       color: Colors.grey,
//                       textAlign: TextAlign.center,
//                       fontweight: FontWeight.normal,
//                     ),
//                   ),
//
//                   const SizedBox(height: 30),
//
//                   // ================= BESTSELLERS =================
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Uihelper.CustomText(
//                           color: Colors.black,
//                           text: "Bestsellers",
//                           fontweight: FontWeight.bold,
//                           fontsize: 16,
//                         ),
//                         const SizedBox(height: 12),
//
//                         SizedBox(
//                           height: 270,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: 3,
//                             itemBuilder: (context, index) {
//                               return Container(
//                                 width: 140,
//                                 margin:
//                                 const EdgeInsets.only(right: 12),
//                                 child: Column(
//                                   crossAxisAlignment:
//                                   CrossAxisAlignment.start,
//                                   children: [
//                                     Stack(
//                                       clipBehavior: Clip.none,
//                                       children: [
//                                         ClipRRect(
//                                           borderRadius:
//                                           BorderRadius.circular(12),
//                                           child: Uihelper.CustomImage(
//                                             img: index == 0
//                                                 ? "image 45.png"
//                                                 : index == 1
//                                                 ? "image 44.png"
//                                                 : "image 46.png",
//                                             height: 140,
//                                             width: double.infinity,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         ),
//
//                                         Positioned(
//                                           bottom: -12,
//                                           right: 8,
//                                           child: Container(
//                                             padding:
//                                             const EdgeInsets.symmetric(
//                                               horizontal: 14,
//                                               vertical: 6,
//                                             ),
//                                             decoration: BoxDecoration(
//                                               color: Colors.white,
//                                               borderRadius:
//                                               BorderRadius.circular(6),
//                                               border: Border.all(
//                                                 color:
//                                                 const Color(0xff27AF34),
//                                                 width: 1.5,
//                                               ),
//                                             ),
//                                             child: Uihelper.CustomText(
//                                               text: "ADD",
//                                               fontsize: 11,
//                                               color:
//                                               const Color(0xff27AF34),
//                                               fontweight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     const SizedBox(height: 18),
//
//                                     Uihelper.CustomText(
//                                       text: index == 0
//                                           ? "Amul Taaza Toned\nFresh Milk"
//                                           : index == 1
//                                           ? "Potato (Aloo)"
//                                           : "Hybrid Tomato",
//                                       fontsize: 12,
//                                       fontweight: FontWeight.w500,
//                                       color: Colors.black,
//                                     ),
//
//                                     const SizedBox(height: 8),
//
//                                     Row(
//                                       children: [
//                                         const Icon(
//                                           Icons.timer,
//                                           size: 14,
//                                           color: Colors.grey,
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Uihelper.CustomText(
//                                           fontweight: FontWeight.normal,
//                                           text: "16 MINS",
//                                           fontsize: 10,
//                                           color: Colors.grey,
//                                         ),
//                                       ],
//                                     ),
//
//                                     const Spacer(),
//
//                                     Uihelper.CustomText(
//                                       color: Colors.black,
//                                       text: "₹ 27",
//                                       fontsize: 14,
//                                       fontweight: FontWeight.bold,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
