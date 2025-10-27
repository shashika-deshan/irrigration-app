
import 'package:flutter/material.dart';
import 'package:untitled/models/Vehicle.dart';
import 'package:untitled/services/FirestoreService.dart';

class VehicleEditForm extends StatefulWidget {
  final Vehicle? vehicle;

  const VehicleEditForm({super.key, this.vehicle});

  @override
  State<VehicleEditForm> createState() => _VehicleEditFormState();
}

class _VehicleEditFormState extends State<VehicleEditForm> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();

  late String _name;
  late String _driver;
  late String _numberPlate;
  late String _status;

  @override
  void initState() {
    super.initState();
    _name = widget.vehicle?.name ?? '';
    _driver = widget.vehicle?.driver ?? '';
    _numberPlate = widget.vehicle?.numberPlate ?? '';
    _status = widget.vehicle?.status ?? 'available';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.vehicle == null ? 'Add Vehicle' : 'Edit Vehicle'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              initialValue: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              onSaved: (value) => _name = value!,
            ),
            TextFormField(
              initialValue: _driver,
              decoration: const InputDecoration(labelText: 'Driver'),
              validator: (value) => value!.isEmpty ? 'Please enter a driver' : null,
              onSaved: (value) => _driver = value!,
            ),
            TextFormField(
              initialValue: _numberPlate,
              decoration: const InputDecoration(labelText: 'Number Plate'),
              validator: (value) =>
                  value!.isEmpty ? 'Please enter a number plate' : null,
              onSaved: (value) => _numberPlate = value!,
            ),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: ['available', 'in_use', 'maintenance']
                  .map((label) => DropdownMenuItem(
                        value: label,
                        child: Text(label),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _status = value!;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              final vehicle = Vehicle(
                id: widget.vehicle?.id ?? '',
                name: _name,
                driver: _driver,
                numberPlate: _numberPlate,
                status: _status,
              );
              if (widget.vehicle == null) {
                await _firestoreService.addVehicle(vehicle);
              } else {
                await _firestoreService.updateVehicle(vehicle);
              }
              Navigator.of(context).pop();
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
