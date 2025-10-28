
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/machine.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:provider/provider.dart';
import 'package:myapp/screens/user/machine_detail_screen.dart';

class MachineListScreen extends StatefulWidget {
  const MachineListScreen({super.key});

  @override
  State<MachineListScreen> createState() => _MachineListScreenState();
}

class _MachineListScreenState extends State<MachineListScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search by number, department, make, model, etc.',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: StreamBuilder<List<Machine>>(
            stream: firestoreService.getMachines(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else {
                final machines = snapshot.data
                        ?.where((m) {
                          final query = _searchQuery.toLowerCase();
                          return (m.number?.toLowerCase().contains(query) ?? false) ||
                                 (m.departmentNumber.toLowerCase().contains(query)) ||
                                 (m.make.toLowerCase().contains(query)) ||
                                 (m.model.toLowerCase().contains(query)) ||
                                 (m.location.toLowerCase().contains(query)) ||
                                 (m.engineNumber?.toLowerCase().contains(query) ?? false);
                        })
                        .toList() ??
                    [];
                return ListView.builder(
                  itemCount: machines.length,
                  itemBuilder: (context, index) {
                    final machine = machines[index];
                    return Card(
                      elevation: 4.0,
                      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: ListTile(
                        leading: const FaIcon(FontAwesomeIcons.truck, color: Colors.orangeAccent),
                        title: Text(
                          'Dept: ${machine.departmentNumber} - ${machine.model}',
                          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Number: ${machine.number ?? 'N/A'}'),
                            Text('Location: ${machine.location}'),
                            Text('Condition: ${machine.condition}'),
                          ],
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MachineDetailScreen(machine: machine),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
