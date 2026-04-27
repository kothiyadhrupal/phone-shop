import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageOrdersPage extends StatefulWidget {
  const ManageOrdersPage({super.key});

  @override
  State<ManageOrdersPage> createState() => _ManageOrdersPageState();
}

class _ManageOrdersPageState extends State<ManageOrdersPage> {

  final CollectionReference ordersRef =
      FirebaseFirestore.instance.collection("orders");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Orders",
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: const Color(0xfff4f6fa),

      // 🔥 REALTIME DATA
      body: StreamBuilder<QuerySnapshot>(
        stream: ordersRef.snapshots(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Orders Found"));
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index];

              return orderCard(
                docId: order.id,
                orderId: order.id,
                customerName: order["customerName"],
                totalPrice: "₹${order["totalPrice"]}",
                status: order["status"],
              );
            },
          );
        },
      ),
    );
  }

  // ================= UPDATE STATUS =================
  void updateStatus(String docId, String newStatus) {
    FirebaseFirestore.instance
        .collection("orders")
        .doc(docId)
        .update({"status": newStatus});
  }

  // ================= ORDER CARD =================
  Widget orderCard({
    required String docId,
    required String orderId,
    required String customerName,
    required String totalPrice,
    required String status,
  }) {
    Color statusColor;

    if (status == "Pending") {
      statusColor = Colors.orange;
    } else if (status == "Delivered") {
      statusColor = Colors.green;
    } else {
      statusColor = Colors.red;
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(orderId,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),

                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text("Customer: $customerName",
                style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 5),

            Text("Total: $totalPrice",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),

            const SizedBox(height: 10),

            // 🔥 BUTTONS
            if (status == "Pending")
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: () {
                        updateStatus(docId, "Delivered");
                      },
                      child: const Text("Accept"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red),
                      onPressed: () {
                        updateStatus(docId, "Cancelled");
                      },
                      child: const Text("Cancel"),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}