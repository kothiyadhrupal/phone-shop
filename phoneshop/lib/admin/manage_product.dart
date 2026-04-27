import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageProductsPage extends StatefulWidget {
  const ManageProductsPage({super.key});

  @override
  State<ManageProductsPage> createState() => _ManageProductsPageState();
}

class _ManageProductsPageState extends State<ManageProductsPage> {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f6fa),

      appBar: AppBar(
        title: const Text(
          "Manage Products",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),

      // 🔥 REALTIME DATA
      body: StreamBuilder(
        stream: firestore.collection('products').snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return productCard(products[index]);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        onPressed: () => showProductDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  // ================= PRODUCT CARD =================
  Widget productCard(DocumentSnapshot product) {

    var data = product.data() as Map;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
            child: Image.asset(
              data["image"],
              width: 110,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(data["name"],
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 5),

                  Text(data["price"],
                      style: const TextStyle(
                          fontSize: 16, color: Colors.deepOrange)),

                  const SizedBox(height: 5),

                  Text(
                    data["description"] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "Stock: ${data["stock"]}",
                    style: const TextStyle(color: Colors.green),
                  ),

                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => showProductDialog(
                          product: data,
                          id: product.id,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await firestore
                              .collection('products')
                              .doc(product.id)
                              .delete();
                        },
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= ADD / EDIT =================
  void showProductDialog({Map? product, String? id}) {

    TextEditingController nameController =
        TextEditingController(text: product?["name"] ?? "");

    TextEditingController priceController =
        TextEditingController(text: product?["price"] ?? "");

    TextEditingController imageController =
        TextEditingController(text: product?["image"] ?? "");

    TextEditingController descController =
        TextEditingController(text: product?["description"] ?? "");

    TextEditingController stockController =
        TextEditingController(text: product?["stock"] ?? "");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [

                Container(
                  height: 5,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  product == null ? "Add Product" : "Edit Product",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                buildTextField("Product Name", nameController),
                const SizedBox(height: 10),

                buildTextField("Price", priceController),
                const SizedBox(height: 10),

                buildTextField("Image Path", imageController),
                const SizedBox(height: 10),

                buildTextField("Description", descController),
                const SizedBox(height: 10),

                buildTextField("Stock", stockController),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () async {

                      if (nameController.text.isEmpty ||
                          priceController.text.isEmpty) return;

                      if (product == null) {
                        // ➕ ADD
                        await firestore.collection('products').add({
                          "name": nameController.text,
                          "price": priceController.text,
                          "image": imageController.text,
                          "description": descController.text,
                          "stock": stockController.text,
                        });
                      } else {
                        // ✏️ UPDATE
                        await firestore.collection('products').doc(id).update({
                          "name": nameController.text,
                          "price": priceController.text,
                          "image": imageController.text,
                          "description": descController.text,
                          "stock": stockController.text,
                        });
                      }

                      Navigator.pop(context);
                    },
                    child: const Text("Save"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= TEXTFIELD =================
  Widget buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      cursorColor: Colors.deepOrange,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.deepOrange),
        floatingLabelStyle: const TextStyle(
            color: Colors.deepOrange, fontWeight: FontWeight.bold),
        filled: true,
        fillColor: Colors.grey[100],
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: Colors.deepOrange, width: 2),
        ),
      ),
    );
  }
}