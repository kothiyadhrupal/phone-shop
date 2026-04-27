import 'dart:io';
import 'package:flutter/material.dart';

class MyDetailsPage extends StatelessWidget {
  final String name;
  final String email;
  final String imagePath;

  const MyDetailsPage({
    super.key,
    required this.name,   // ✅ FIXED
    required this.email,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("My Details"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),
      body: Column(
        children: [

          /// 🔶 TOP HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 249, 147, 64),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 46,
                    backgroundImage: imagePath.startsWith('assets/')
                        ? AssetImage(imagePath) as ImageProvider
                        : FileImage(File(imagePath)),
                  ),
                ),
                const SizedBox(height: 10),
                Text(name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text(email,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// 📄 DETAILS LIST
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [

                  detailTile(Icons.person, "Full Name", name),
                  detailTile(Icons.email, "Email", email),
                  detailTile(Icons.verified_user, "Account Type", "User"),
                  detailTile(Icons.calendar_month, "Member Since", "2026"),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 TILE
  Widget detailTile(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 249, 147, 64)
              .withOpacity(0.1),
          child: Icon(icon,
              color: const Color.fromARGB(255, 249, 147, 64)),
        ),
        title: Text(title,
            style: const TextStyle(fontSize: 13, color: Colors.grey)),
        subtitle: Text(value,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}