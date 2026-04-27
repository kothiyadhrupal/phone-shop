import 'package:flutter/material.dart';
import 'cart_page.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map product; 
  final List cart;

  const ProductDetailsPage({
    super.key,
    required this.product,
    required this.cart,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  bool addedToCart = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      /// 🔥 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xfff99340),
        title: Text(widget.product["name"]), // ✅ Map use
      ),

      /// 🔥 BODY
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 📸 IMAGE
            Container(
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                widget.product["image"], // ✅ Map
                height: 230,
                fit: BoxFit.contain,
              ),
            ),

            /// 📦 DETAILS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(bottom: 80),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    widget.product["name"],
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    widget.product["description"] ?? "",
                    style: TextStyle(
                        fontSize: 15, color: Colors.grey[600]),
                  ),

                  const SizedBox(height: 12),

                  /// ⭐ RATING (optional)
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.orange, size: 18),
                      const SizedBox(width: 5),
                      Text(
                        "${widget.product["rating"] ?? "4.5"} (${widget.product["reviews"] ?? "100"} reviews)",
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// 💰 PRICE
                  Text(
                    widget.product["price"],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xfff99340),
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 📦 STOCK
                  Text(
                    "Stock: ${widget.product["stock"]}",
                    style: const TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// 🔥 BUTTONS
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Row(
          children: [

            /// 🛒 ADD TO CART
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      addedToCart ? Colors.grey : const Color(0xfff99340),
                ),
                onPressed: addedToCart
                    ? null
                    : () {
                        setState(() {
                          addedToCart = true;
                        });

                        /// ✅ ADD MAP DATA
                        widget.cart.add(widget.product);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CartPage(cart: widget.cart),
                          ),
                        );
                      },
                icon: const Icon(Icons.shopping_cart),
                label: Text(addedToCart ? "Added" : "Add to Cart"),
              ),
            ),

            const SizedBox(width: 10),

            /// 💳 BUY NOW
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Confirm Purchase"),
                      content: Text(
                          "Do you want to buy ${widget.product["name"]}?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Order placed for ${widget.product["name"]} 🎉"),
                              ),
                            );
                          },
                          child: const Text("Buy"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("Buy Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}