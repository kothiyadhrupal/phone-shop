import 'package:flutter/material.dart';

class WishlistPage extends StatefulWidget {
  final List wishlist;
  final List cart;

  const WishlistPage({
    super.key,
    required this.wishlist,
    required this.cart,
  });

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: const Color(0xfff99340),
        centerTitle: true,
        title: const Text(
          "Wishlist",
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: widget.wishlist.isEmpty
          ? const Center(
              child: Text(
                "No items in wishlist",
                style: TextStyle(
                    fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: widget.wishlist.length,
              itemBuilder: (context, index) {
                var item = widget.wishlist[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),

                  child: Row(
                    children: [

                      /// IMAGE
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(12),
                          color: Colors.grey[200],
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(12),
                          child: item["image"] != null
                              ? Image.network(
                                  item["image"],
                                  fit: BoxFit.cover,
                                )
                              : const Icon(Icons.image),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// DETAILS
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            /// NAME
                            Text(
                              item["name"] ?? "No name",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            /// PRICE
                            Text(
                              "₹${item["price"] ?? ""}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xfff99340),
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// BUTTONS
                            Row(
                              children: [

                                /// ADD TO CART
                                Expanded(
                                  child: ElevatedButton.icon(
                                    style:
                                        ElevatedButton.styleFrom(
                                      backgroundColor:
                                          Colors.green,
                                      shape:
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(
                                                8),
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        widget.cart
                                            .add(item);
                                        widget.wishlist
                                            .removeAt(index);
                                      });

                                      ScaffoldMessenger.of(
                                              context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Added to cart")),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.shopping_cart,
                                      size: 16,
                                    ),
                                    label: const Text("Cart"),
                                  ),
                                ),

                                const SizedBox(width: 8),

                                /// REMOVE
                                IconButton(
                                  style: IconButton.styleFrom(
                                    backgroundColor:
                                        Colors.red.shade50,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      widget.wishlist
                                          .removeAt(index);
                                    });

                                    ScaffoldMessenger.of(
                                            context)
                                        .showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Removed")),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}