
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/machine.dart';
import '../services/firestore_service.dart';
import '../widgets/machine_card.dart';

class MachineListScreen extends StatefulWidget {
  const MachineListScreen({super.key});

  @override
  State<MachineListScreen> createState() => _MachineListScreenState();
}

class _MachineListScreenState extends State<MachineListScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            decoration: const InputDecoration(
              labelText: 'Search by name, number, or location',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: StreamBuilder<List<Machine>>(
            stream: Provider.of<FirestoreService>(context).getMachines(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No machines found.'));
              }

              final machines = snapshot.data!.where((machine) {
                final queryLower = _searchQuery.toLowerCase();
                final nameLower = machine.name.toLowerCase();
                final numberLower = machine.number.toLowerCase();
                final locationLower = machine.location.toLowerCase();

                return nameLower.contains(queryLower) ||
                       numberLower.contains(queryLower) ||
                       locationLower.contains(queryLower);
              }).toList();

              return ListView.builder(
                itemCount: machines.length,
                itemBuilder: (context, index) {
                  return MachineCard(machine: machines[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
