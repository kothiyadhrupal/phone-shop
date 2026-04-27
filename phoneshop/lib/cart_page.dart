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
  // Original products list (Price is int)
  final List products = [
    ["iPhone 14", "Latest iPhone", 70000],
    ["Samsung Galaxy S22", "Flagship Samsung", 65000],
    ["OnePlus 10 Pro", "High-performance OnePlus", 60000],
    ["Google Pixel 6", "Pure Android Experience", 55000],
  ];

  List cart = [];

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
                      builder: (_) => CartPage(cart: List.from(cart)),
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
                      style: const TextStyle(color: Colors.white, fontSize: 12),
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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.phone_android, size: 50),
              title: Text(item[0].toString()),
              subtitle: Text(item[1].toString()),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("₹${item[2]}", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 30,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
                      ),
                      onPressed: () => addToCart(item),
                      child: const Text("Add", style: TextStyle(fontSize: 12, color: Colors.white)),
                    ),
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
      var item = widget.cart[i];
      
      // Fix: Direct int parsing without replaceAll if it's already a number
      int price = 0;
      if (item[2] is int) {
        price = item[2];
      } else {
        price = int.tryParse(item[2].toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      }
      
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
                      int q = quantity[index] ?? 1;

                      return ListTile(
                        leading: const Icon(Icons.shopping_bag),
                        title: Text(item[0].toString()),
                        subtitle: Text("Price: ₹${item[2]} x $q"),
                        trailing: Text(
                          "₹${(item[2] is int ? item[2] : 0) * q}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total: ₹${getTotalPrice()}",
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 249, 147, 64),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutPage(
                                cart: widget.cart,
                                quantity: Map.from(quantity),
                              ),
                            ),
                          );
                        },
                        child: const Text("Checkout", style: TextStyle(color: Colors.white)),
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

  const CheckoutPage({super.key, required this.cart, required this.quantity});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  TextEditingController couponController = TextEditingController();
  int discount = 0;
  String message = "";

  int getTotal() {
    int total = 0;
    for (int i = 0; i < widget.cart.length; i++) {
      var item = widget.cart[i];
      int price = 0;
      
      if (item[2] is int) {
        price = item[2];
      } else {
        price = int.tryParse(item[2].toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      }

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
        backgroundColor: const Color.fromARGB(255, 249, 147, 64),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const TextField(decoration: InputDecoration(labelText: "Name")),
            const TextField(decoration: InputDecoration(labelText: "Address")),
            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                itemCount: widget.cart.length,
                itemBuilder: (context, index) {
                  var item = widget.cart[index];
                  int q = widget.quantity[index] ?? 1;
                  int price = item[2] is int ? item[2] : 0;

                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(item[0].toString()),
                      subtitle: Text("Qty: $q"),
                      trailing: Text(
                        "₹${price * q}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: couponController,
                    decoration: const InputDecoration(hintText: "Coupon Code (SAVE10)"),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 249, 147, 64),
                  ),
                  onPressed: applyCoupon,
                  child: const Text("Apply", style: TextStyle(color: Colors.white)),
                )
              ],
            ),
            const SizedBox(height: 10),
            if (message.isNotEmpty)
              Text(
                message,
                style: TextStyle(
                  color: message.contains("Invalid") ? Colors.red : Colors.green,
                ),
              ),
            const Divider(),
            _priceRow("Total:", "₹$total"),
            _priceRow("Discount:", "- ₹$discount", isDiscount: true),
            const Divider(),
            _priceRow("Final Total:", "₹$finalTotal", isBold: true),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 249, 147, 64),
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
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.popUntil(context, (route) => route.isFirst);
                        },
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Place Order", style: TextStyle(color: Colors.white, fontSize: 18)),
            )
          ],
        ),
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isDiscount = false, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: isDiscount ? Colors.red : (isBold ? Colors.green : Colors.black),
              )),
        ],
      ),
    );
  }
}