import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'manage_user.dart';
import 'manage_product.dart';
import 'manage_order.dart';
import 'special_offer.dart';
import 'admin_login.dart';
import 'manage_category.dart';
class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f6fa),

      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),

      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.deepOrange,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.admin_panel_settings,
                      size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Admin Panel",
                      style: TextStyle(color: Colors.white, fontSize: 22)),
                ],
              ),
            ),

            drawerItem(context, Icons.dashboard, "Dashboard", null),

            drawerItem(context, Icons.people, "Manage Users",
                const ManageUsersPage()),

            drawerItem(context, Icons.shopping_bag, "Manage Products",
                const ManageProductsPage()),

            drawerItem(context, Icons.shopping_cart, "Manage Orders",
                const ManageOrdersPage()),

            drawerItem(context, Icons.local_offer, "Special Offer",
                const SpecialOfferPage()),
                drawerItem(
  context,
  Icons.category,
  "Manage Category",
  const ManageCategoryPage(),
),

            const Spacer(),

ListTile(
  leading: const Icon(Icons.logout),
  title: const Text("Logout"),
  onTap: () {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const AdminLoginPage()),
      (route) => false, 
    );
  },
),          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Welcome Admin ",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Dashboard Overview",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: summaryCard("Users", "120", Icons.people)),
                const SizedBox(width: 10),
                Expanded(child: summaryCard("Products", "80", Icons.shopping_bag)),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: summaryCard("Orders", "45", Icons.shopping_cart)),
                const SizedBox(width: 10),
                Expanded(child: summaryCard("Offers", "5", Icons.local_offer)),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            actionTile(context, "Manage Users", Icons.people,
                const ManageUsersPage()),

            actionTile(context, "Manage Products", Icons.shopping_bag,
                const ManageProductsPage()),

            actionTile(context, "Manage Orders", Icons.receipt_long,
                const ManageOrdersPage()),

            actionTile(context, "Special Offers", Icons.local_offer,
                const SpecialOfferPage()),
actionTile(
  context,
  "Manage Category",
  Icons.category,
  const ManageCategoryPage(),
),
                
          ],
        ),
      ),
    );
  }

  Widget drawerItem(
      BuildContext context, IconData icon, String title, Widget? page) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        if (page != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        }
      },
    );
  }

  Widget summaryCard(String title, String count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 10),
          Text(count,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

 Widget actionTile(
      BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepOrange),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}