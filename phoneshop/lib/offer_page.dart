import 'package:flutter/material.dart';
import 'cart_page.dart';

class OfferPage extends StatefulWidget {
  final List products;
  final List cart;

  const OfferPage({
    super.key,
    required this.products,
    required this.cart,
  });

  @override
  State<OfferPage> createState() => _OfferPageState();
}

class _OfferPageState extends State<OfferPage> {

  String selectedCoupon = "No Coupon";
  int discountPercent = 0;

  List<String> coupons = [
    "No Coupon",
    "SAVE10",
    "SAVE20",
    "FLAT500",
  ];

  void applyCoupon(String value) {
    setState(() {
      selectedCoupon = value;

      if (value == "SAVE10") {
        discountPercent = 10;
      } else if (value == "SAVE20") {
        discountPercent = 20;
      } else {
        discountPercent = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List offerProducts = widget.products.where((phone) {
      int price = int.parse(phone[2].replaceAll('₹', ''));
      return price <= 60000;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      appBar: AppBar(
        title: const Text("🔥 Special Offers"),
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
        centerTitle: true,
      ),

      body: Column(
        children: [

          /// 🔥 COUPON DROPDOWN
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const Text("Apply Coupon: "),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedCoupon,
                    items: coupons.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      );
                    }).toList(),
                    onChanged: (value) {
                      applyCoupon(value!);
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// PRODUCT GRID
          Expanded(
            child: offerProducts.isEmpty
                ? const Center(
                    child: Text("No Offers Available 😢"),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: offerProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.80,
                    ),
                    itemBuilder: (context, index) {
                      var phone = offerProducts[index];

                      int originalPrice =
                          int.parse(phone[2].replaceAll('₹', ''));

                      int offerPrice = (originalPrice * 0.8).toInt();

                      int finalPrice =
                          (offerPrice - (offerPrice * discountPercent / 100))
                              .toInt();

                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFF3E0), Colors.white],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.2),
                              blurRadius: 10,
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// BADGE
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                              child: Text(
                                "${20 + discountPercent}% OFF",
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),

                            /// IMAGE
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(phone[3]),
                              ),
                            ),

                            /// DETAILS
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(phone[0],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),

                                  Row(
                                    children: [
                                      const Icon(Icons.star,
                                          size: 14, color: Colors.amber),
                                      Text("${phone[4]}"),
                                    ],
                                  ),

                                  Row(
                                    children: [
                                      Text(
                                        "₹$originalPrice",
                                        style: const TextStyle(
                                          decoration:
                                              TextDecoration.lineThrough,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        "₹$finalPrice",
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 5),

                            /// ADD BUTTON
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color.fromARGB(255, 249, 147, 64),
                                ),
                                onPressed: () {
                                  var newProduct = [
                                    phone[0],
                                    phone[1],
                                    "₹$finalPrice",
                                    phone[3],
                                    phone[4],
                                    phone[5],
                                  ];

                                  widget.cart.add(newProduct);

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          CartPage(cart: widget.cart),
                                    ),
                                  );
                                },
                                child: const Text("Add"),
                              ),
                            ),

                            const SizedBox(height: 8),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}