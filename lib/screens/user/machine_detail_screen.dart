
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/machine.dart';

class MachineDetailScreen extends StatelessWidget {
  final Machine machine;

  const MachineDetailScreen({super.key, required this.machine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${machine.make} ${machine.model}',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildDetailRow('Machine Number', machine.number ?? 'N/A'),
            _buildDetailRow('Department Number', machine.departmentNumber),
            _buildDetailRow('Make', machine.make),
            _buildDetailRow('Model', machine.model),
            _buildDetailRow('Serial Number', machine.serialNumber ?? 'N/A'),
            _buildDetailRow('Engine Number', machine.engineNumber ?? 'N/A'),
            _buildDetailRow('Location', machine.location),
            _buildDetailRow('Operator', machine.operator ?? 'N/A'),
            _buildDetailRow('Condition', machine.condition),
            _buildDetailRow('Details', machine.details ?? 'N/A'),
            _buildDetailRow('Created By', machine.createdBy),
            _buildDetailRow('Last Updated', machine.lastUpdated.toDate().toString()),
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
