import 'package:flutter/material.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        title: const Text("Help Center"),
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),

      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          /// ❓ FAQ SECTION
          const Text("FAQs",
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          helpItem("How to place an order?"),
          helpItem("How to cancel order?"),
          helpItem("How to track order?"),
          helpItem("Return & Refund policy"),

          const SizedBox(height: 20),

          /// 📞 CONTACT SUPPORT
          const Text("Contact Support",
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          const Card(
            child: ListTile(
              leading: Icon(Icons.phone, color: Colors.orange),
              title: Text("Call Us"),
              subtitle: Text("+91 9876543210"),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.email, color: Colors.orange),
              title: Text("Email"),
              subtitle: Text("support@phonemart.com"),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 FAQ ITEM
  Widget helpItem(String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}