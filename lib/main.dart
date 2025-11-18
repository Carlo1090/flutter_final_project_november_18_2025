import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/add_item_screen.dart';
import 'screens/item_details_screen.dart';
import 'models/items.dart';

void main() {
  runApp(const LostFoundApp());
}

class LostFoundApp extends StatelessWidget {
  const LostFoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Lost & Found",
      debugShowCheckedModeBanner: false,

      // ROUTES (3+)
      routes: {
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddItemScreen(),
      },

      // onGenerateRoute for dynamic routes
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final item = settings.arguments as Item;

          return MaterialPageRoute(
            builder: (context) => ItemDetailsScreen(item: item),
          );
        }
        return null;
      },

      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Arial'),
    );
  }
}
