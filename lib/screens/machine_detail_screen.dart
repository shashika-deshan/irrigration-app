import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../models/machine.dart';

class MachineDetailScreen extends StatelessWidget {
  final Machine machine;

  const MachineDetailScreen({super.key, required this.machine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(machine.name),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('machines').doc(machine.id).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Machine not found.'));
          }

          final updatedMachine = Machine.fromFirestore(snapshot.data!);

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: ${updatedMachine.name}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Number: ${updatedMachine.number}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Location: ${updatedMachine.location}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Condition: ${updatedMachine.condition}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text(
                  'Last Updated: ${DateFormat.yMMMd().add_jm().format(updatedMachine.lastUpdated.toDate())}',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
