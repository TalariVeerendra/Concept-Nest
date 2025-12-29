import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              style: const TextStyle(color: Colors.white, fontSize: 16),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: "Search........",
                hintStyle: TextStyle(color: Colors.white),

                prefixIcon: Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.transparent,
                border: InputBorder.none,
                suffixIcon: Icon(Icons.mic, color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildRecentContact("UPSC", context),
                _buildRecentContact("Bank", context),
                _buildRecentContact("Navy", context),
                _buildRecentContact("Railway", context),
                _buildRecentContact("Army", context),
                _buildRecentContact("UPSC", context),
                _buildRecentContact("Bank", context),
                _buildRecentContact("Navy", context),
                _buildRecentContact("Railway", context),
                _buildRecentContact("Army", context),
                // _buildRecentContact("Valleys", context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentContact(String name, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              '',
            ),
          ),
          SizedBox(height: 5),
          Text(name, style: TextStyle(fontSize: 15, color: Colors.black)),
        ],
      ),
    );
  }
}
