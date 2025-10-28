
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/vehicle.dart';
import 'package:myapp/models/machine.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:myapp/widgets/vehicle_edit_form.dart';
import 'package:myapp/widgets/machine_edit_form.dart';

class AssetManagementScreen extends StatelessWidget {
  const AssetManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Asset Management'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Vehicles'),
              Tab(text: 'Machines'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Vehicle List
            StreamProvider<List<Vehicle>>.value(
              value: firestoreService.getVehicles(),
              initialData: const [],
              child: Consumer<List<Vehicle>>(
                builder: (context, vehicles, child) {
                  return ListView.builder(
                    itemCount: vehicles.length,
                    itemBuilder: (context, index) {
                      final vehicle = vehicles[index];
                      return ListTile(
                        title: Text(vehicle.make),
                        subtitle: Text(vehicle.model),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) =>
                                      VehicleEditForm(vehicle: vehicle),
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

            // Machine List
            StreamProvider<List<Machine>>.value(
              value: firestoreService.getMachines(),
              initialData: const [],
              child: Consumer<List<Machine>>(
                builder: (context, machines, child) {
                  return ListView.builder(
                    itemCount: machines.length,
                    itemBuilder: (context, index) {
                      final machine = machines[index];
                      return ListTile(
                        title: Text(machine.make),
                        subtitle: Text(machine.model),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) =>
                                      MachineEditForm(machine: machine),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                await firestoreService.deleteMachine(machine.id);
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
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Determine which tab is active and show the correct form
            final tabController = DefaultTabController.of(context);
            if (tabController.index == 0) {
              showDialog(
                context: context,
                builder: (context) => const VehicleEditForm(),
              );
            } else {
              showDialog(
                context: context,
                builder: (context) => const MachineEditForm(),
              );
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
