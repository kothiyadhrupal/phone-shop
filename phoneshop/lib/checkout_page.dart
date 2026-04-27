import 'package:flutter/material.dart';
import 'order_page.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;
  final Map<int, int> quantity;

  const CheckoutPage({
    super.key,
    required this.cart,
    required this.quantity,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int getTotal() {
    int total = 0;

    for (int i = 0; i < widget.cart.length; i++) {
      var item = widget.cart[i];

      // Safely extract price string
      String priceStr = item["price"]?.toString() ?? "₹0";

      // Convert to int
      int price = int.tryParse(priceStr.replaceAll("₹", "")) ?? 0;

      // Get quantity, default to 1
      int q = widget.quantity[i] ?? 1;

      total += price * q;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    int total = getTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🛒 CART LIST
            Expanded(
              child: widget.cart.isEmpty
                  ? const Center(child: Text("Cart is empty"))
                  : ListView.builder(
                      itemCount: widget.cart.length,
                      itemBuilder: (context, index) {
                        var item = widget.cart[index];

                        String name = item["name"]?.toString() ?? "No Name";
                        String priceStr = item["price"]?.toString() ?? "₹0";

                        int q = widget.quantity[index] ?? 1;

                        return Card(
                          child: ListTile(
                            title: Text(name),
                            subtitle: Text("Price: $priceStr  x$q"),
                            trailing: Text(
                              "₹${(int.tryParse(priceStr.replaceAll("₹", "")) ?? 0) * q}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            Text(
              "Total: ₹$total",
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🧾 PLACE ORDER BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                /// 🔥 SAVE ORDER
                Orders.orderList.add({
                  "items": List.from(widget.cart),
                  "total": total,
                  "date": DateTime.now().toString(),
                });

                /// 🧹 CLEAR CART
                widget.cart.clear();
                widget.quantity.clear();

                /// 🚀 NAVIGATE
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OrderPage(),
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
