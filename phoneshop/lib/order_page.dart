import 'package:flutter/material.dart';

class Orders {
  static List<Map<String, dynamic>> orderList = [];
}

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: Colors.orange,
      ),
      body: Orders.orderList.isEmpty
          ? const Center(child: Text("No Orders Yet"))
          : ListView.builder(
              itemCount: Orders.orderList.length,
              itemBuilder: (context, index) {
                var order = Orders.orderList[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Order ${index + 1}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold)),

                        const SizedBox(height: 5),

                        ...order['items'].map<Widget>((item) {
                          return Text("${item[0]} - ${item[2]}");
                        }).toList(),

                        const SizedBox(height: 5),

                        Text("Total: ₹${order['total']}",
                            style: const TextStyle(color: Colors.green)),

                        Text("Date: ${order['date']}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}