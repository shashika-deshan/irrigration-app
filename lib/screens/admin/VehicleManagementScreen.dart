
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled/models/Vehicle.dart';
import 'package:untitled/services/FirestoreService.dart';
import 'package:untitled/widgets/VehicleEditForm.dart';

class VehicleManagementScreen extends StatelessWidget {
  const VehicleManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      body: StreamProvider<List<Vehicle>>.value(
        value: firestoreService.getVehicles(),
        initialData: const [],
        child: Consumer<List<Vehicle>>(
          builder: (context, vehicles, child) {
            return ListView.builder(
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                final vehicle = vehicles[index];
                return ListTile(
                  title: Text(vehicle.name),
                  subtitle: Text(vehicle.numberPlate),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => VehicleEditForm(vehicle: vehicle),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await firestoreService.deleteVehicle(vehicle.id);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const VehicleEditForm(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
