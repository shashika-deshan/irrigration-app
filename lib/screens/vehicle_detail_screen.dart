import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../models/vehicle.dart';

class VehicleDetailScreen extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleDetailScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(vehicle.name),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('vehicles').doc(vehicle.id).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Vehicle not found.'));
          }

          final updatedVehicle = Vehicle.fromFirestore(snapshot.data!);

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: ${updatedVehicle.name}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Number: ${updatedVehicle.number}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Location: ${updatedVehicle.location}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Condition: ${updatedVehicle.condition}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text(
                  'Last Updated: ${DateFormat.yMMMd().add_jm().format(updatedVehicle.lastUpdated.toDate())}',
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
