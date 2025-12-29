import 'package:conceptnest/home/widgets/main_screen_toother_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecommendScreen extends StatelessWidget {
  const RecommendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Recommended",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Text("See All", style: TextStyle(color: Colors.blue)),
          ],
        ),
        GridView.builder(
          padding: EdgeInsets.only(top: 10),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 👈 2 cards per row
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.9,
          ),
          itemCount: 8,
          itemBuilder: (context, index) {
            return _buildMatterCard(
              "Tirupati",

              "Tirupati is a famous pilgrimage city located in Chittoor district of Andhra Pradesh, India. It is well known for the Sri Venkateswara Temple, situated on the Tirumala hills, which is dedicated to Lord Venkateswara, an incarnation of Lord Vishnu. Tirupati is one of the most visited religious places in the world, attracting millions of devotees every year. The temple is renowned for its spiritual significance, rich traditions, and the belief that prayers offered here are fulfilled. Tirupati is also known for its well-organized temple administration, laddu prasadam, and serene natural surroundings.",
              "https://upload.wikimedia.org/wikipedia/commons/4/4e/Tirumala_090615.jpg",
              context,
            );
          },
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Subjects",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Text("See All", style: TextStyle(color: Colors.blue)),
          ],
        ),
        SizedBox(
          height: 200,
          child: GridView.builder(
            padding: EdgeInsets.only(top: 10),
            shrinkWrap: true,
            // physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1, // 👈 2 cards per row
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: 8,
            itemBuilder: (_, index) {
              return _buildMatterCard(
                "Tirupati",

                "Tirupati is a famous pilgrimage city located in Chittoor district of Andhra Pradesh, India. It is well known for the Sri Venkateswara Temple, situated on the Tirumala hills, which is dedicated to Lord Venkateswara, an incarnation of Lord Vishnu. Tirupati is one of the most visited religious places in the world, attracting millions of devotees every year. The temple is renowned for its spiritual significance, rich traditions, and the belief that prayers offered here are fulfilled. Tirupati is also known for its well-organized temple administration, laddu prasadam, and serene natural surroundings.",
                "https://upload.wikimedia.org/wikipedia/commons/4/4e/Tirumala_090615.jpg",
                context,
              );
            },
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Padding(padding: EdgeInsets.all(5)),
            Text(
              "Explanations",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Text("See All", style: TextStyle(color: Colors.blue)),
          ],
        ),
        SizedBox(
          height: 200,
          child: GridView.builder(
            padding: EdgeInsets.only(top: 10),
            shrinkWrap: true,
            // physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1, // 👈 2 cards per row
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: 8,
            itemBuilder: (_, index) {
              return _buildMatterCard(
                "Tirupati",

                "Tirupati is a famous pilgrimage city located in Chittoor district of Andhra Pradesh, India. It is well known for the Sri Venkateswara Temple, situated on the Tirumala hills, which is dedicated to Lord Venkateswara, an incarnation of Lord Vishnu. Tirupati is one of the most visited religious places in the world, attracting millions of devotees every year. The temple is renowned for its spiritual significance, rich traditions, and the belief that prayers offered here are fulfilled. Tirupati is also known for its well-organized temple administration, laddu prasadam, and serene natural surroundings.",
                "https://upload.wikimedia.org/wikipedia/commons/4/4e/Tirumala_090615.jpg",
                context,
              );
            },
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Sub Topics",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Text("See All", style: TextStyle(color: Colors.blue)),
          ],
        ),
        SizedBox(
          height: 200,
          child: GridView.builder(
            padding: EdgeInsets.only(top: 10),
            shrinkWrap: true,
            // physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1, // 👈 2 cards per row
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemCount: 8,
            itemBuilder: (_, index) {
              return _buildMatterCard("UPSC", "", "", context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMatterCard(
    String name,
    String disc,
    String imageUrl,
    BuildContext context,
  ) {
    return Container(
      // padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),

      child: Column(
        // mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MainScreenToOtnerScreen(),
                  ),
                );
              },
              child: Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.blue.shade400, Colors.blue.shade800],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        "UPSC",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // 🔹 BOTTOM TEXT
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white,
                              Colors.black.withOpacity(0.6),
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // 🔹 FAVOURITE ICON
                    Positioned(
                      top: 6,
                      right: 6,
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
