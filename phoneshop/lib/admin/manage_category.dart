import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageCategoryPage extends StatefulWidget {
  const ManageCategoryPage({super.key});

  @override
  State<ManageCategoryPage> createState() => _ManageCategoryPageState();
}

class _ManageCategoryPageState extends State<ManageCategoryPage> {
  TextEditingController categoryController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  CollectionReference categoriesRef =
      FirebaseFirestore.instance.collection("categories");

  /// ➕ ADD CATEGORY
  void addCategory() async {
    String name = categoryController.text.trim();
    String image = imageController.text.trim();

    if (name.isEmpty || image.isEmpty) return;

    await categoriesRef.add({
      "name": name,
      "image": image,
      "createdAt": Timestamp.now(),
    });

    categoryController.clear();
    imageController.clear();
  }

  /// ❌ DELETE
  void deleteCategory(String id) async {
    await categoriesRef.doc(id).delete();
  }

  /// ✏️ EDIT
  void editCategory(String id, String oldName, String oldImage) {
    categoryController.text = oldName;
    imageController.text = oldImage;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Category"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(
                labelText: "Category Name",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: "Image Path",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              categoryController.clear();
              imageController.clear();
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await categoriesRef.doc(id).update({
                "name": categoryController.text.trim(),
                "image": imageController.text.trim(),
              });

              categoryController.clear();
              imageController.clear();
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    categoryController.dispose();
    imageController.dispose();
    super.dispose();
  }

  /// ✅ SAFE IMAGE BUILDER (FIXED)
  ImageProvider? getImage(String image) {
    if (image.isEmpty || image == "assets/") {
      return null;
    }

    if (image.startsWith("http")) {
      return NetworkImage(image);
    } else {
      return AssetImage(image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Categories"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            /// 🔹 ADD CATEGORY UI
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [

                    /// CATEGORY NAME
                    TextField(
                      controller: categoryController,
                      decoration: InputDecoration(
                        labelText: "Category Name",
                        labelStyle:
                            const TextStyle(color: Colors.deepOrange),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.deepOrange, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.deepOrange, width: 2.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// IMAGE PATH
                    TextField(
                      controller: imageController,
                      decoration: InputDecoration(
                        labelText: "Image Path (assets/...)",
                        labelStyle:
                            const TextStyle(color: Colors.deepOrange),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.deepOrange, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.deepOrange, width: 2.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                        ),
                        onPressed: addCategory,
                        child: const Text("Add Category"),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 CATEGORY LIST
            Expanded(
              child: StreamBuilder(
                stream: categoriesRef.snapshots(),
                builder: (context, AsyncSnapshot snapshot) {

                  if (!snapshot.hasData) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  final docs = snapshot.data.docs;

                  if (docs.isEmpty) {
                    return const Center(
                      child: Text("No Categories Found"),
                    );
                  }

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {

                      var doc = docs[index];
                      var data =
                          doc.data() as Map<String, dynamic>;

                      String name = data["name"] ?? "";
                      String image = data["image"] ?? "";

                      return Card(
                        margin:
                            const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [

                              /// 🔶 ORANGE BORDER AREA
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 8),
                                  decoration: BoxDecoration(
                                    color:
                                        Colors.orange.shade50,
                                    borderRadius:
                                        BorderRadius.circular(
                                            12),
                                    border: Border.all(
                                      color:
                                          Colors.deepOrange,
                                      width: 2,
                                    ),
                                  ),
                                  child: Row(
                                    children: [

                                      /// IMAGE
                                      Container(
                                        padding:
                                            const EdgeInsets
                                                .all(2),
                                        decoration:
                                            BoxDecoration(
                                          shape:
                                              BoxShape.circle,
                                          border: Border.all(
                                            color: Colors
                                                .deepOrange,
                                            width: 2,
                                          ),
                                        ),
                                        child: CircleAvatar(
                                          radius: 22,
                                          backgroundColor:
                                              Colors
                                                  .grey[200],
                                          backgroundImage:
                                              getImage(image),
                                          child: (image
                                                      .isEmpty ||
                                                  image ==
                                                      "assets/")
                                              ? const Icon(
                                                  Icons
                                                      .category,
                                                  color: Colors
                                                      .deepOrange,
                                                )
                                              : null,
                                        ),
                                      ),

                                      const SizedBox(
                                          width: 10),

                                      /// NAME
                                      Text(
                                        name,
                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              /// ACTION BUTTONS
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue),
                                    onPressed: () =>
                                        editCategory(
                                            doc.id,
                                            name,
                                            image),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        deleteCategory(
                                            doc.id),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}