import 'package:flutter/material.dart';

class SpecialOfferPage extends StatefulWidget {
  const SpecialOfferPage({super.key});

  @override
  State<SpecialOfferPage> createState() => _SpecialOfferPageState();
}

class _SpecialOfferPageState extends State<SpecialOfferPage> {

  // 🔥 OFFERS WITH LOCAL IMAGES
  List<Map<String, String>> offers = [
    {
      "title": "Flat 50% Off",
      "subtitle": "On all smartphones",
      "image": "assets/offer1.jpg"
    },
    {
      "title": "Buy 1 Get 1",
      "subtitle": "Accessories deal",
      "image": "assets/offer2.jpg"
    },
    {
      "title": "Mega Sale",
      "subtitle": "Up to 70% OFF",
      "image": "assets/offer3.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f6fa),

      appBar: AppBar(
        title: const Text(
          "Special Offers",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: offers.length,
        itemBuilder: (context, index) {
          return offerCard(offers[index], index);
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () => showOfferDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  // ================= PREMIUM CARD =================
  Widget offerCard(Map offer, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Stack(
        children: [

          // 🖼 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Image.asset(
              offer["image"],
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),

          // 🌈 OVERLAY
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.transparent,
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
          ),

          // 📦 CONTENT
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // 🔥 BADGE
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    " OFFER",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // TEXT
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer["title"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      offer["subtitle"],
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),

                // ACTION BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: () =>
                            showOfferDialog(offer: offer, index: index),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            offers.removeAt(index);
                          });
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void showOfferDialog({Map? offer, int? index}) {

    TextEditingController titleController =
        TextEditingController(text: offer?["title"] ?? "");

    TextEditingController subtitleController =
        TextEditingController(text: offer?["subtitle"] ?? "");

    TextEditingController imageController =
        TextEditingController(text: offer?["image"] ?? "");

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(offer == null ? "Add Offer" : "Edit Offer"),
          content: SingleChildScrollView(
            child: Column(
              children: [

                TextField(
                  controller: titleController,
                  decoration:
                      const InputDecoration(labelText: "Offer Title"),
                ),

                TextField(
                  controller: subtitleController,
                  decoration:
                      const InputDecoration(labelText: "Description"),
                ),

                TextField(
                  controller: imageController,
                  decoration:
                      const InputDecoration(labelText: "Image Path"),
                ),
              ],
            ),
          ),
          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {

                if (titleController.text.isEmpty ||
                    subtitleController.text.isEmpty ||
                    imageController.text.isEmpty) return;

                setState(() {
                  if (offer == null) {
                    offers.add({
                      "title": titleController.text,
                      "subtitle": subtitleController.text,
                      "image": imageController.text,
                    });
                  } else {
                    offers[index!] = {
                      "title": titleController.text,
                      "subtitle": subtitleController.text,
                      "image": imageController.text,
                    };
                  }
                });

                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }
}