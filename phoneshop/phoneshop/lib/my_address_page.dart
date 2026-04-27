import 'package:flutter/material.dart';

class MyAddressPage extends StatefulWidget {
  const MyAddressPage({super.key});

  @override
  State<MyAddressPage> createState() => _MyAddressPageState();
}

class _MyAddressPageState extends State<MyAddressPage> {
  List<Map<String, String>> addresses = [
    {
      "title": "Home",
      "address": "Street 1, Rajkot, Gujarat - 360001",
      "phone": "9876543210"
    }
  ];

  /// 🔹 INPUT STYLE
  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.orange),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.orange, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  /// 🔹 ADD / EDIT FORM
  void openAddressForm({int? index}) {
    TextEditingController titleController = TextEditingController(
        text: index != null ? addresses[index]["title"] : "");
    TextEditingController addressController = TextEditingController(
        text: index != null ? addresses[index]["address"] : "");
    TextEditingController phoneController = TextEditingController(
        text: index != null ? addresses[index]["phone"] : "");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 15,
              right: 15,
              top: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(index == null ? "Add Address" : "Edit Address",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),

              const SizedBox(height: 15),

              TextField(
                controller: titleController,
                decoration: inputStyle("Title"),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: addressController,
                decoration: inputStyle("Full Address"),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: phoneController,
                decoration: inputStyle("Phone Number"),
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  if (index == null) {
                    setState(() {
                      addresses.add({
                        "title": titleController.text,
                        "address": addressController.text,
                        "phone": phoneController.text,
                      });
                    });
                  } else {
                    setState(() {
                      addresses[index] = {
                        "title": titleController.text,
                        "address": addressController.text,
                        "phone": phoneController.text,
                      };
                    });
                  }
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  /// 🗑️ DELETE
  void deleteAddress(int index) {
    setState(() {
      addresses.removeAt(index);
    });
  }

  /// 🔥 MODERN CARD UI
  Widget addressCard(int index) {
    var data = addresses[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔶 TITLE + ACTIONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.orange),
                  const SizedBox(width: 5),
                  Text(
                    data["title"]!,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.grey),
                    onPressed: () {
                      openAddressForm(index: index);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteAddress(index);
                    },
                  ),
                ],
              )
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(Icons.home, size: 18, color: Colors.grey),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  data["address"]!,
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.phone, size: 18, color: Colors.grey),
              const SizedBox(width: 5),
              Text(data["phone"]!),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        title: const Text("My Address"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            Expanded(
              child: ListView.builder(
                itemCount: addresses.length,
                itemBuilder: (context, index) => addressCard(index),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("Add New Address"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.all(15),
                ),
                onPressed: () {
                  openAddressForm();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}