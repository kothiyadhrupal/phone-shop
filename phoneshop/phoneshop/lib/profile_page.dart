import 'dart:io';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'order_page.dart';
import 'my_details_page.dart';
import 'my_address_page.dart';
import 'help_center_page.dart';
import 'notifications_page.dart';

class ProfilePage extends StatefulWidget {
  final User currentUser;
  final List orders; // ✅ receive orders

  const ProfilePage({
    super.key,
    required this.currentUser,
    required this.orders,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late String name;
  late String email;
  late String imagePath;

  @override
  void initState() {
    super.initState();
    name = widget.currentUser.name;
    email = widget.currentUser.email;
    imagePath = widget.currentUser.image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// 👤 PROFILE INFO
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: imagePath.startsWith('assets/')
                      ? AssetImage(imagePath) as ImageProvider
                      : FileImage(File(imagePath)),
                ),
                const SizedBox(width: 15),

                /// NAME + EMAIL
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(email,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 16)),
                    ],
                  ),
                ),

                /// EDIT BUTTON
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.orange),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfilePage(
                          name: name,
                          email: email,
                          imagePath: imagePath,
                        ),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        name = result['name'];
                        email = result['email'];
                        imagePath = result['imagePath'];
                      });
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// 📋 MENU OPTIONS
            Expanded(
              child: ListView(
                children: [
                  /// ✅ MY ORDERS (FIXED)
                  profileItem(Icons.shopping_bag_outlined, "My Orders", () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const OrderPage(),
    ),
  );

                  }),

                  profileItem(Icons.person_outline, "My Details", () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => MyDetailsPage(
        name: name,
        email: email,
        imagePath: imagePath,
      ),
    ),
  );
}),
                  
                  profileItem(Icons.location_on_outlined, "My Address", () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MyAddressPage(),
    ),
  );
}),
profileItem(Icons.help_center, "Help Center", () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const HelpCenterPage(),
    ),
  );
}),
                 

                  profileItem(Icons.notifications_outlined, "Notifications", () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const NotificationsPage(),
    ),
  );
}),

                  
                ],
              ),
            ),

            /// 🔓 LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color.fromARGB(255, 249, 147, 64),
                  padding: const EdgeInsets.all(15),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginPage()),
                  );
                },
                child:
                    const Text("Logout", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 REUSABLE ITEM
  Widget profileItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading:
            Icon(icon, color: const Color.fromARGB(255, 249, 147, 64)),
        title: Text(title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w500)),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}


/// ✏️ EDIT PROFILE PAGE
class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;
  final String imagePath;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.imagePath,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late String imagePath;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    imagePath = widget.imagePath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor:
            const Color.fromARGB(255, 249, 147, 64),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 50,
              backgroundImage: imagePath.startsWith('assets/')
                  ? AssetImage(imagePath) as ImageProvider
                  : FileImage(File(imagePath)),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color.fromARGB(255, 249, 147, 64),
                  padding: const EdgeInsets.all(15),
                ),
                onPressed: () {
                  Navigator.pop(context, {
                    'name': nameController.text,
                    'email': emailController.text,
                    'imagePath': imagePath,
                  });
                },
                child: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}