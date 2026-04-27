import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),

      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [

          /// 🏷 OFFER
          Card(
            child: ListTile(
              leading: Icon(Icons.local_offer, color: Colors.orange),
              title: Text("50% OFF on iPhone 15"),
              subtitle: Text("Limited time offer! Grab now 🔥"),
            ),
          ),

          /// 📦 ORDER
          Card(
            child: ListTile(
              leading: Icon(Icons.shopping_bag, color: Colors.orange),
              title: Text("Order Placed"),
              subtitle: Text("Your order #123 has been placed"),
            ),
          ),

          /// 🚚 DELIVERY
          Card(
            child: ListTile(
              leading: Icon(Icons.delivery_dining, color: Colors.orange),
              title: Text("Out for Delivery"),
              subtitle: Text("Your order is on the way 🚚"),
            ),
          ),

          /// ✅ DELIVERED
          Card(
            child: ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Order Delivered"),
              subtitle: Text("Your order has been delivered successfully"),
            ),
          ),
        ],
      ),
    );
  }
}