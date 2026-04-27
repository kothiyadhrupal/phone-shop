import 'package:flutter/material.dart';
import 'order_page.dart';

class CheckoutPage extends StatefulWidget {
  final List cart;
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
      int price =
          int.parse(widget.cart[i][2].replaceAll("₹", "").trim());

      int q = widget.quantity[i] ?? 1;

      total += price * q;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    int total = getTotal();

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Text("Total: ₹$total",
                style: const TextStyle(fontSize: 22)),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                /// 🔥 SAVE ORDER
                Orders.orderList.add({
                  "items": List.from(widget.cart),
                  "total": total,
                  "date": DateTime.now().toString(),
                });

                /// OPTIONAL: CLEAR CART
                widget.cart.clear();

                /// GO TO ORDERS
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