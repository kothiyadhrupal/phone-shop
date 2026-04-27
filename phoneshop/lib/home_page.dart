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

  String selectedCategory = "all";
  TextEditingController searchController = TextEditingController();
  String searchText = "";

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
      WishlistPage(wishlist: favorites, cart: cart),
CartPage(cart: cart.cast<Map<String, dynamic>>()),
      ProfilePage(
        currentUser: widget.currentUser,
        orders: cart,
      ),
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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage:
                          AssetImage(widget.currentUser.image),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(getGreeting(),
                            style:
                                TextStyle(fontSize: 12, color: subTextColor)),
                        Text(widget.currentUser.name,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: textColor)),
                      ],
                    ),
                  ],
                ),

                Row(
                  children: [
                    Stack(
                      children: [
                        IconButton(
                          icon: Icon(Icons.shopping_bag, color: textColor),
                          onPressed: () {
                            setState(() {
                              selectedIndex = 2;
                            });
                          },
                        ),
                        if (cart.isNotEmpty)
                          Positioned(
                            right: 5,
                            top: 5,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text("${cart.length}",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 10)),
                            ),
                          ),
                      ],
                    ),
                    IconButton(
                      icon: Icon(
                        isDarkMode
                            ? Icons.light_mode
                            : Icons.dark_mode,
                        color: textColor,
                      ),
                      onPressed: toggleTheme,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// SEARCH
          TextField(
  controller: searchController,
  onChanged: (value) {
    setState(() {
      searchText = value.toLowerCase();
    });
  },
  decoration: InputDecoration(
    hintText: "Search",

    /// 🟠 ORANGE ICON
    prefixIcon: const Icon(
      Icons.search,
      color: Colors.grey,
    ),

    filled: true,
    fillColor: Colors.grey[200],
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
  ),
),
            const SizedBox(height: 10),

            /// CATEGORY
            SizedBox(
  height: 90,
  child: StreamBuilder<QuerySnapshot>(
    stream: FirebaseFirestore.instance
        .collection("categories")
        .snapshots(),
    builder: (context, snapshot) {

      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }

      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
        return const Center(child: Text("No Categories"));
      }

      var docs = snapshot.data!.docs;

      return ListView(
        scrollDirection: Axis.horizontal,
        children: [

          /// 🔵 ALL CATEGORY
          GestureDetector(
  onTap: () {
    setState(() {
      selectedCategory = "all";
    });
  },
  child: categoryItem(
    "All",
    "assets/all3.jpg", 
    selectedCategory == "all",
  ),
),
          /// 🔥 FIREBASE CATEGORIES
          ...docs.map((doc) {
            var data = doc.data() as Map<String, dynamic>;

            String name = (data["name"] ?? "").toString();
            String image = (data["image"] ?? "").toString();

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedCategory = name.toLowerCase().trim();
                });
              },
              child: categoryItem(
                name,
                image,
                selectedCategory == name.toLowerCase().trim(),
              ),
            );
          }).toList(),
        ],
      );
    },
  ),
),
            const SizedBox(height: 10),

            //BannerSlider(images: sliderImages),

            const SizedBox(height: 10),

            /// PRODUCTS
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('products')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  var docs = snapshot.data!.docs;

                  var filtered = docs.where((doc) {
  var data = doc.data() as Map<String, dynamic>;

  /// 🔥 CATEGORY FILTER
  bool matchCategory = selectedCategory == "all" ||
      data["category"].toString().toLowerCase().trim() == selectedCategory;

  /// 🔍 SEARCH FILTER
  bool matchSearch = data["name"]
      .toString()
      .toLowerCase()
      .contains(searchText);

  return matchCategory && matchSearch;
}).toList();

                  return GridView.builder(
                    itemCount: filtered.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      var data = filtered[index].data();

                      return productCard(
                        data,
                        data["name"],
                        data["description"] ?? "",
                        data["price"],
                        data["image"],
                        "4.5",
                        "100",
                        false,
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

  /// CATEGORY ITEM
  Widget categoryItem(String name, String? image, bool isSelected) {
  return Padding(
    padding: const EdgeInsets.only(right: 12),
    child: Column(
      children: [
        /// 🔵 ROUND IMAGE
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? const Color(0xfff99340) : Colors.transparent,
              width: 2,
            ),
          ),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Colors.grey[200],

            backgroundImage: image != null
                ? (image.startsWith("http")
                    ? NetworkImage(image)
                    : AssetImage(image) as ImageProvider)
                : null,

            child: image == null
                ? const Icon(Icons.category, color: Colors.orange)
                : null,
          ),
        ),

        const SizedBox(height: 5),

        /// 📝 NAME
        Text(
          name,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xfff99340) : Colors.black,
          ),
        ),
      ],
    ),
  );
}
  /// PRODUCT CARD (same as yours - no change)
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
    Color subTextColor,
  ) {
    bool isFav = favorites.any((e) => e["name"] == phone["name"]);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: image.startsWith("http")
                      ? Image.network(image)
                      : Image.asset(image),
                ),

                Positioned(
                  right: 5,
                  top: 5,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isFav) {
                          favorites.removeWhere(
                              (e) => e["name"] == phone["name"]);
                        } else {
                          favorites.add(phone);
                        }
                      });
                    },
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(
                        isFav
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

         Text(
  name,
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
  style: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 14,
    color: textColor,
  ),
),

const SizedBox(height: 4),

Text(
  "₹ $price",
  style: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 13,
    color: const Color(0xfff99340),
  ),
),
          Row(
            children: [
              Expanded(
  child: ElevatedButton(
    onPressed: () {
      setState(() {
        cart.add(phone);
      });
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xfff99340), 
      foregroundColor: Colors.white,                ),
    child: const Text("Add"),
  ),
),
const SizedBox(width: 8),
OutlinedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsPage(
          product: phone,
          cart: cart,
        ),
      ),
    );
  },
  style: OutlinedButton.styleFrom(
    foregroundColor: const Color(0xfff99340), 
    side: const BorderSide(
      color: Color(0xfff99340), 
    ),
  ),
  child: const Text("View"),
),
            ],
          )
        ],
      ),
    );
  }
}