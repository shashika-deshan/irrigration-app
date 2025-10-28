
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/vehicle.dart';
import '../services/firestore_service.dart';
import '../widgets/vehicle_card.dart';

class VehicleListScreen extends StatefulWidget {
  const VehicleListScreen({super.key});

  @override
  State<VehicleListScreen> createState() => _VehicleListScreenState();
}

class _VehicleListScreenState extends State<VehicleListScreen> {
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
              labelText: 'Search by number, make, model or location',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: StreamBuilder<List<Vehicle>>(
            stream: Provider.of<FirestoreService>(context).getVehicles(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No vehicles found.'));
              }

              final vehicles = snapshot.data!.where((vehicle) {
                final queryLower = _searchQuery.toLowerCase();
                final numberLower = vehicle.number.toLowerCase();
                final makeLower = vehicle.make.toLowerCase();
                final modelLower = vehicle.model.toLowerCase();
                final locationLower = vehicle.location.toLowerCase();

                return numberLower.contains(queryLower) ||
                       makeLower.contains(queryLower) ||
                       modelLower.contains(queryLower) ||
                       locationLower.contains(queryLower);
              }).toList();

              return ListView.builder(
                itemCount: vehicles.length,
                itemBuilder: (context, index) {
                  return VehicleCard(vehicle: vehicles[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
