import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ================== MAIN APP ==================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}

/// ================== PRODUCT PAGE ==================
class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List cart = [];

  List products = [
    ["iPhone 14", "Latest iPhone", "₹70000", "assets/iphone.jpg"],
    ["Samsung S23", "Flagship Samsung", "₹65000", "assets/iph.jpg"],
  ];

  void addToCart(List product) {
    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${product[0]} added to cart")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("Products"),
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CartPage(cart: cart),
                    ),
                  );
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
                    child: Text(
                      "${cart.length}",
                      style: const TextStyle(
                          color: Colors.white, fontSize: 12),
                    ),
                  ),
                )
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (context, index) {
          var item = products[index];

          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset(item[3], width: 50),
              title: Text(item[0]),
              subtitle: Text(item[1]),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item[2],
                      style: const TextStyle(color: Colors.orange)),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color.fromARGB(255, 249, 147, 64),
                    ),
                    onPressed: () => addToCart(item),
                    child: const Text("Add"),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ================== CART PAGE ==================
class CartPage extends StatefulWidget {
  final List cart;
  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  Map<int, int> quantity = {};

  int getTotalPrice() {
    int total = 0;
    for (int i = 0; i < widget.cart.length; i++) {
      int price =
          int.parse(widget.cart[i][2].replaceAll("₹", ""));
      int q = quantity[i] ?? 1;
      total += price * q;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),
      body: widget.cart.isEmpty
          ? const Center(child: Text("Cart is Empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      var item = widget.cart[index];
                      quantity.putIfAbsent(index, () => 1);

                      return ListTile(
                        leading: Image.asset(item[3], width: 50),
                        title: Text(item[0]),
                        subtitle: Text(item[2]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                onPressed: () {
                                  setState(() {
                                    if ((quantity[index] ?? 1) > 1) {
                                      quantity[index] =
                                          (quantity[index] ?? 1) - 1;
                                    }
                                  });
                                },
                                icon: const Icon(Icons.remove)),
                            Text("${quantity[index]}"),
                            IconButton(
                                onPressed: () {
                                  setState(() {
                                    quantity[index] =
                                        (quantity[index] ?? 1) + 1;
                                  });
                                },
                                icon: const Icon(Icons.add)),
                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  widget.cart.removeAt(index);
                                });
                              },
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// TOTAL + BUTTON
                Container(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text("₹${getTotalPrice()}",
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 249, 147, 64),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutPage(
                                cart: widget.cart,
                                quantity: quantity,
                              ),
                            ),
                          );
                        },
                        child: const Text("Checkout"),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}

/// ================== CHECKOUT PAGE ==================
class CheckoutPage extends StatefulWidget {
  final List cart;
  final Map<int, int> quantity;

  const CheckoutPage(
      {super.key, required this.cart, required this.quantity});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  TextEditingController couponController =
      TextEditingController();

  int discount = 0;
  String message = "";

  int getTotal() {
    int total = 0;
    for (int i = 0; i < widget.cart.length; i++) {
      int price =
          int.parse(widget.cart[i][2].replaceAll("₹", ""));
      int q = widget.quantity[i] ?? 1;
      total += price * q;
    }
    return total;
  }

  void applyCoupon() {
    String code = couponController.text.toUpperCase();
    int total = getTotal();

    setState(() {
      if (code == "SAVE10") {
        discount = (total * 0.10).toInt();
        message = "10% Discount Applied";
      } else {
        discount = 0;
        message = "Invalid Coupon";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = getTotal();
    int finalTotal = total - discount;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor:
            const Color.fromARGB(255, 249, 147, 64),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            /// USER INFO
            TextField(
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Address"),
            ),

            const SizedBox(height: 15),

            /// PRODUCT LIST
            Expanded(
              child: ListView.builder(
                itemCount: widget.cart.length,
                itemBuilder: (context, index) {
                  var item = widget.cart[index];
                  int q = widget.quantity[index] ?? 1;

                  return Card(
                    child: ListTile(
                      leading: Image.asset(item[3], width: 50),
                      title: Text(item[0]),
                      subtitle: Text("Qty: $q"),
                      trailing: Text(
                        "₹${int.parse(item[2].replaceAll("₹", "")) * q}",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),

            /// COUPON
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: couponController,
                    decoration: const InputDecoration(
                        hintText: "Coupon Code"),
                  ),
                ),
                ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 249, 147, 64), // orange
  ),
  onPressed: applyCoupon,
  child: const Text("Apply"),
) ],
            ),

            const SizedBox(height: 10),

            Text(
              message,
              style: TextStyle(
                color: message.contains("Invalid")
                    ? Colors.red
                    : Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            /// PRICE DETAILS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total:",
                    style: TextStyle(fontSize: 16)),
                Text("₹$total",
                    style: const TextStyle(fontSize: 16)),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Discount:",
                    style: TextStyle(fontSize: 16)),
                Text(
                  "- ₹$discount",
                  style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Final Total:",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                Text(
                  "₹$finalTotal",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// PLACE ORDER
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color.fromARGB(255, 249, 147, 64),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Success"),
                    content: const Text("Order Placed!"),
                    actions: [
                      TextButton(
  style: TextButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 249, 147, 64),
    foregroundColor: Colors.white, // text color
  ),
  onPressed: () {
    Navigator.pop(context);
  },
  child: const Text("OK"),
),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 249, 147, 64),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.popUntil(
                              context, (route) => route.isFirst);
                        },
                        child: const Text("Go to Home"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}