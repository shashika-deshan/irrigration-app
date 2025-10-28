
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/vehicle.dart';

class VehicleDetailScreen extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleDetailScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${vehicle.make} ${vehicle.model}',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildDetailRow('Vehicle Number', vehicle.number ?? 'N/A'),
            _buildDetailRow('Department Number', vehicle.departmentNumber ?? 'N/A'),
            _buildDetailRow('Make', vehicle.make),
            _buildDetailRow('Model', vehicle.model),
            _buildDetailRow('Chassis Number', vehicle.chassisNumber ?? 'N/A'),
            _buildDetailRow('Engine Number', vehicle.engineNumber ?? 'N/A'),
            _buildDetailRow('Location', vehicle.location),
            _buildDetailRow('Driver', vehicle.driver ?? 'N/A'),
            _buildDetailRow('Condition', vehicle.condition),
            _buildDetailRow('Details', vehicle.details ?? 'N/A'),
            _buildDetailRow('Created By', vehicle.createdBy),
            _buildDetailRow('Last Updated', vehicle.lastUpdated.toDate().toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.roboto(),
            ),
          ),
        ],
      ),
    );
  }
}
