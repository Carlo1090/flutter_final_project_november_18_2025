import 'package:flutter/material.dart';
import '../models/items.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Item> items = [
    Item(
      title: "Lost Wallet",
      description: "Black leather wallet found near library",
      location: "Library",
      image: "assets/wallet.png",
    ),
    Item(
      title: "Lost Phone",
      description: "Samsung phone found in cafeteria",
      location: "Cafeteria",
      image: "assets/phone.png",
    ),
  ];

  // Function passed as a parameter
  void addNewItem(Item item) {
    setState(() {
      items.add(item);
    });
  }

  int pageIndex = 0; // BottomNavBar Example

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lost & Found"), centerTitle: true),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        onTap: (i) => setState(() => pageIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Items"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add', arguments: addNewItem);
        },
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Image.asset(item.image, width: 40),
              title: Text(item.title),
              subtitle: Text(item.location),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushNamed(context, '/details', arguments: item);
              },
            ),
          );
        },
      ),
    );
  }
}
