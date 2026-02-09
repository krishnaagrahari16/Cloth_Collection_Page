import 'package:flutter/material.dart';
import 'screens/collections_screen.dart';

void main() {
  runApp(const ClothCollectionApp());
}

/// Main application widget
/// Entry point for the cloth collection UI
class ClothCollectionApp extends StatelessWidget {
  const ClothCollectionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cloth Collection',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CollectionsScreen(),
    );
  }
}
