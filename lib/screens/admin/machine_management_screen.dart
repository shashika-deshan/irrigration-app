import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/machine.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:myapp/widgets/machine_edit_form.dart';

class MachineManagementScreen extends StatelessWidget {
  const MachineManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      body: StreamProvider<List<Machine>>.value(
        value: firestoreService.getMachines(),
        initialData: const [],
        child: Consumer<List<Machine>>(
          builder: (context, machines, child) {
            return ListView.builder(
              itemCount: machines.length,
              itemBuilder: (context, index) {
                final machine = machines[index];
                return ListTile(
                  title: Text(machine.name),
                  subtitle: Text(machine.number),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const MachineEditForm(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
