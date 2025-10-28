import 'package:flutter/material.dart';
import 'package:myapp/screens/admin/vehicle_management_screen.dart';
import 'package:myapp/screens/admin/machine_management_screen.dart';
import 'package:myapp/services/auth_service.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService auth = AuthService();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          actions: <Widget>[
            TextButton.icon(
              icon: const Icon(Icons.person, color: Colors.white),
              label: const Text(
                'Logout',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                await auth.signOut();
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Vehicles', icon: Icon(Icons.directions_car)),
              Tab(text: 'Machines', icon: Icon(Icons.build)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [VehicleManagementScreen(), MachineManagementScreen()],
        ),
      ),
    );
  }
}
