import 'package:flutter/material.dart';
import '../models/items.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final Function addItem =
        ModalRoute.of(context)!.settings.arguments as Function;

    return Scaffold(
      appBar: AppBar(title: const Text("Add Lost/Found Item")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Item Title"),
            ),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                addItem(
                  Item(
                    title: titleController.text,
                    description: descriptionController.text,
                    location: locationController.text,
                    image: "assets/default.png",
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Add Item"),
            ),
          ],
        ),
      ),
    );
  }
}
