import 'package:blinkit_app/repository/widget/uihelper.dart';
import 'package:flutter/material.dart';

class Printscreen extends StatelessWidget {
  const Printscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3D6),
      body: Column(
        children: [
          // ================= HEADER =================
          SizedBox(
            height: 190,
            child: Stack(
              children: [
                Container(
                  height: 190,
                  width: double.infinity,
                  color: Colors.yellow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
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
                              height: 40,
                              width: 40,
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
                              child: Uihelper.CustomText(
                                text:
                                "Sujal Dave, Ratanada, Jodhpur (Raj)",
                                color: Colors.black,
                                fontweight: FontWeight.normal,
                                fontsize: 12,
                              ),
                            ),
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

                // ================= SEARCH BAR =================
                Positioned(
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
                ),
              ],
            ),
          ),

          const SizedBox(height: 54),

          // ================= TITLE =================
          Uihelper.CustomText(
            text: "Print Store",
            color: Colors.black,
            fontweight: FontWeight.bold,
            fontsize: 32,
            fontfamily: 'Inter',
          ),
          const SizedBox(height: 5),
          Uihelper.CustomText(
            text: "Blinkit ensures secure prints at every stage",
            color: const Color(0xff9C9C9C),
            fontweight: FontWeight.bold,
            fontsize: 14,
            fontfamily: 'Inter',
          ),

          // ================= DOCUMENTS CARD (UPDATED UI) =================
          Padding(
            padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT CONTENT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Uihelper.CustomText(
                          text: "Documents",
                          color: Colors.black,
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                          fontfamily: "Inter",
                        ),
                        const SizedBox(height: 8),

                        _bullet("Price starting at rs 3/page"),
                        _bullet("Paper quality: 70 GSM"),
                        _bullet("Single side prints"),

                        const SizedBox(height: 12),

                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff27AF34),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 11,
                            ),
                          ),
                          child: Uihelper.CustomText(
                            text: "Upload Files",
                            color: Colors.white,
                            fontweight: FontWeight.bold,
                            fontsize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // RIGHT IMAGE
                  Align(
                    alignment: Alignment.topRight,
                    child: Uihelper.CustomImage(
                      img: "image 62.png",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= BULLET WIDGET =================
  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Uihelper.CustomText(
            text: "✦",
            color: const Color(0xff9C9C9C),
            fontweight: FontWeight.bold,
            fontsize: 12,
            fontfamily: "Inter",
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Uihelper.CustomText(
              text: text,
              color: const Color(0xff9C9C9C),
              fontweight: FontWeight.normal,
              fontsize: 12,
              fontfamily: "Inter",
            ),
          ),
        ],
      ),
    );
  }
}
