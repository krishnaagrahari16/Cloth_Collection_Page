import 'package:flutter/material.dart';
import '../models/collection.dart';
import '../services/mock_data_service.dart';
import '../widgets/collection_card.dart';

/// Main collections screen displaying all collections with accordion behavior
/// Only one collection can be expanded at a time
class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({Key? key}) : super(key: key);

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  // List of all collections
  late List<Collection> collections;

  @override
  void initState() {
    super.initState();
    // Load mock data when screen initializes
    collections = MockDataService.getCollections();
  }

  /// Handles collection card tap
  /// Expands tapped collection and collapses others
  void _handleCollectionTap(int index) {
    setState(() {
      // Toggle the tapped collection
      final isCurrentlyExpanded = collections[index].isExpanded;

      // Collapse all collections first
      for (var collection in collections) {
        collection.isExpanded = false;
      }

      // Expand the tapped collection (unless it was already expanded)
      collections[index].isExpanded = !isCurrentlyExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // In a real app, this would navigate back
            // For now, we'll just show a snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Back button pressed'),
                duration: Duration(seconds: 1),
              ),
            );
          },
        ),
        title: const Text(
          'Collections',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: collections.length,
        itemBuilder: (context, index) {
          return CollectionCard(
            collection: collections[index],
            onTap: () => _handleCollectionTap(index),
          );
        },
      ),
    );
  }
}
