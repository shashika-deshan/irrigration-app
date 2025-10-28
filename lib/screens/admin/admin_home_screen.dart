import 'package:flutter/material.dart';
import 'add_item_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Add Vehicle'),
              Tab(text: 'Add Machine'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            AddItemScreen(itemType: 'vehicle'),
            AddItemScreen(itemType: 'machine'),
          ],
        ),
      ),
    );
  }
}
