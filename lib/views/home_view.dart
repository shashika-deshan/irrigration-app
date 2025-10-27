
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/vehicle.dart';
import '../models/machine.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: <Widget>[
          TextButton.icon(
            icon: const Icon(Icons.person, color: Colors.white),
            label: const Text('Logout', style: TextStyle(color: Colors.white)),
            onPressed: () async {
              await authService.signOut();
            },
          )
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamProvider<List<Vehicle>>.value(
              value: firestoreService.getVehicles(),
              initialData: const [],
              child: VehicleList(),
            ),
          ),
          Expanded(
            child: StreamProvider<List<Machine>>.value(
              value: firestoreService.getMachines(),
              initialData: const [],
              child: MachineList(),
            ),
          ),
        ],
      ),
    );
  }
}

class VehicleList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vehicles = Provider.of<List<Vehicle>>(context);

    return ListView.builder(
      itemCount: vehicles.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(vehicles[index].name),
          subtitle: Text(vehicles[index].id),
        );
      },
    );
  }
}

class MachineList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final machines = Provider.of<List<Machine>>(context);

    return ListView.builder(
      itemCount: machines.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(machines[index].name),
          subtitle: Text(machines[index].id),
        );
      },
    );
  }
}
