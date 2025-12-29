import 'package:conceptnest/explanation/go_to_another.dart';
import 'package:conceptnest/services/question_services.dart';
import 'package:flutter/material.dart';
// import '../services/data_service.dart';
// import 'widgets/main_screen_toother_screen.dart';

class ExplanationScreen extends StatelessWidget {
  const ExplanationScreen({super.key});

  Future<Map<String, List<dynamic>>> loadAllData() async {
    final recommended = await DataService.getRecommended();
    // final subjects = await DataService.getSubjects();
    // final explanations = await DataService.getExplanations();
    // final subtopics = await DataService.getSubTopics();

    return {
      "recommended": recommended,
      // "subjects": subjects,
      // "explanations": explanations,
      // "subtopics": subtopics,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Expalnation")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: FutureBuilder<Map<String, List<dynamic>>>(
          future: loadAllData(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final recommended = snapshot.data!["recommended"]!;
            // final subjects = snapshot.data!["subjects"]!;
            // final explanations = snapshot.data!["explanations"]!;
            // final subtopics = snapshot.data!["subtopics"]!;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _titleRow("Recommended"),
                  _grid(recommended, context),
                  // _titleRow("Subjects"),
                  // _horizontalGrid(subjects, context),
                  // _titleRow("Explanations"),
                  // _horizontalGrid(explanations, context),
                  // _titleRow("Sub Topics"),
                  // _horizontalGrid(subtopics, context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _titleRow(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const Text("See All", style: TextStyle(color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _grid(List list, BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (_, index) {
        return _buildMatterCard(list[index], context);
      },
    );
  }

  Widget _horizontalGrid(List list, BuildContext context) {
    return SizedBox(
      height: 200,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (_, index) {
          return _buildMatterCard(list[index], context);
        },
      ),
    );
  }

  Widget _buildMatterCard(Map item, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => GoToAnother(data: item)),
        );
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.blue.shade800],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                item["title"] ?? "No Title",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item["description"],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

 
}

// import 'package:flutter/material.dart';
// // import 'package:flutter/widgets.dart';

// class ExplanationScreen extends StatelessWidget {
//   const ExplanationScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Explanation",
//           style: TextStyle(
//             fontSize: 32,
//             fontWeight: FontWeight.bold,
//             color: const Color.fromARGB(255, 13, 3, 155),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,

//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Explanation",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                   ),
//                   Text("See All", style: TextStyle(color: Colors.blue)),
//                 ],
//               ),
//               SizedBox(
//                 height: 200,
//                 child: GridView.builder(
//                   padding: EdgeInsets.only(top: 10),
//                   shrinkWrap: true,
//                   // physics: NeverScrollableScrollPhysics(),
//                   scrollDirection: Axis.horizontal,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 1, // 👈 2 cards per row
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 12,
//                     childAspectRatio: 0.9,
//                   ),
//                   itemCount: 8,
//                   itemBuilder: (_, index) {
//                     return _buildMatterCard("", "", "");
//                   },
//                 ),
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Sub-Topics",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                   ),
//                   Text("See All", style: TextStyle(color: Colors.blue)),
//                 ],
//               ),
//               SizedBox(
//                 height: 200,
//                 child: GridView.builder(
//                  padding: EdgeInsets.only(top: 10),
//                   shrinkWrap: true,
//                   // physics: NeverScrollableScrollPhysics(),
//                   scrollDirection: Axis.horizontal,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 1, // 👈 2 cards per row
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 12,
//                     childAspectRatio: 0.9,
//                   ),
//                   itemCount: 8,
//                   itemBuilder: (_, index) {
//                     return _buildMatterCard("", "", "");
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMatterCard(String name, String disc, String imageUrl) {
//     return Container(
//       // padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//       ),

//       child: Column(
//         // mainAxisAlignment: MainAxisAlignment.end,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(15),
//             child: Container(
//               height: 170,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [Colors.blue.shade400, Colors.blue.shade800],
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   Center(
//                     child: Text(
//                       "UPSC",
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),

//                   // 🔹 BOTTOM TEXT
//                   Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [Colors.white, Colors.black.withOpacity(0.6)],
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "",
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             "",
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               color: Colors.white70,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // 🔹 FAVOURITE ICON
//                   Positioned(
//                     top: 6,
//                     right: 6,
//                     child: IconButton(
//                       icon: const Icon(
//                         Icons.favorite_border,
//                         color: Colors.white,
//                       ),
//                       onPressed: () {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
