import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'wishlist_page.dart';
import 'login_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import 'ProductDetailsPage.dart';
class HomePage extends StatefulWidget {
  final User currentUser;

  const HomePage({super.key, required this.currentUser});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Map> favorites = [];
  List<Map> cart = [];
  bool isDarkMode = false;
  int selectedIndex = 0;

  String selectedCategory = "All";

  List<String> sliderImages = [
    "assets/all2.jpg",
    "assets/b2.jpg",
    "assets/b3.jpg",
  ];

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  List<Widget> pages() {
    return [
      buildHomeContent(),
      CartPage(cart: cart),
      ProfilePage(currentUser: widget.currentUser, orders: cart),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      body: pages()[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xfff99340),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Fav"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  /// ================= HOME =================
  Widget buildHomeContent() {

    Color textColor = isDarkMode ? Colors.white : Colors.black;
    Color subTextColor = isDarkMode ? Colors.grey[300]! : Colors.grey;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${getGreeting()}, ${widget.currentUser.name}",
                    style: TextStyle(color: textColor)),

                IconButton(
                  icon: Icon(
                    isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: textColor,
                  ),
                  onPressed: toggleTheme,
                )
              ],
            ),

            const SizedBox(height: 10),

            /// SEARCH
            TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),

            const SizedBox(height: 10),

            BannerSlider(images: sliderImages),

            const SizedBox(height: 10),

            /// 🔥 FIREBASE PRODUCTS
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('products')
                    .snapshots(),
                builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  var docs = snapshot.data!.docs;

                  return GridView.builder(
                    itemCount: docs.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {

                      var data = docs[index].data() as Map;

                      bool isFavorite = favorites.contains(data);

                      return productCard(
                        data,
                        data["name"],
                        data["description"] ?? "",
                        data["price"],
                        data["image"],
                        "4.5",
                        "100",
                        isFavorite,
                        textColor,
                        subTextColor,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= PRODUCT CARD =================
  Widget productCard(
      Map phone,
      String name,
      String description,
      String price,
      String image,
      String rating,
      String reviews,
      bool isFavorite,
      Color textColor,
      Color subTextColor) {

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// IMAGE
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: image.startsWith("http")
                  ? Image.network(image, fit: BoxFit.contain)
                  : Image.asset(image, fit: BoxFit.contain),
            ),
          ),

          const SizedBox(height: 5),

          Text(name,
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: textColor)),

          Text(description,
              style: TextStyle(fontSize: 11, color: subTextColor)),

          Text(price,
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: textColor)),

          const SizedBox(height: 5),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xfff99340)),
                  onPressed: () {
                    setState(() {
                      cart.add(phone);
                    });
                  },
                  child: const Text("Add"),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailsPage(product: phone, cart: cart),
                      ),
                    );
                  },
                  child: const Text("View"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

/// ================= SLIDER =================
class BannerSlider extends StatefulWidget {
  final List<String> images;
  const BannerSlider({super.key, required this.images});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  PageController controller = PageController(viewportFraction: 0.9);
  int index = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 3), (t) {
      if (index < widget.images.length - 1) {
        index++;
      } else {
        index = 0;
      }
      controller.animateToPage(index,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeIn);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: PageView.builder(
        controller: controller,
        itemCount: widget.images.length,
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(widget.images[i], fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}