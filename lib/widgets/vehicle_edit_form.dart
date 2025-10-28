
import 'package:flutter/material.dart';
import 'package:myapp/models/vehicle.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VehicleEditForm extends StatefulWidget {
  final Vehicle? vehicle;

  const VehicleEditForm({super.key, this.vehicle});

  @override
  State<VehicleEditForm> createState() => _VehicleEditFormState();
}

class _VehicleEditFormState extends State<VehicleEditForm> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();

  late String _number;
  String? _departmentNumber;
  late String _make;
  late String _model;
  String? _chassisNumber;
  String? _engineNumber;
  late String _location;
  String? _driver;
  late String _condition;
  String? _details;

  @override
  void initState() {
    super.initState();
    _number = widget.vehicle?.number ?? '';
    _departmentNumber = widget.vehicle?.departmentNumber;
    _make = widget.vehicle?.make ?? '';
    _model = widget.vehicle?.model ?? '';
    _chassisNumber = widget.vehicle?.chassisNumber;
    _engineNumber = widget.vehicle?.engineNumber;
    _location = widget.vehicle?.location ?? '';
    _driver = widget.vehicle?.driver;
    _condition = widget.vehicle?.condition ?? 'Available';
    _details = widget.vehicle?.details;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.vehicle == null ? 'Add Vehicle' : 'Edit Vehicle'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: _number,
                decoration: const InputDecoration(labelText: 'Vehicle Number'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a vehicle number' : null,
                onSaved: (value) => _number = value!,
              ),
              TextFormField(
                initialValue: _departmentNumber,
                decoration: const InputDecoration(labelText: 'Department Number (optional)'),
                onSaved: (value) => _departmentNumber = value,
              ),
              TextFormField(
                initialValue: _make,
                decoration: const InputDecoration(labelText: 'Make'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a make' : null,
                onSaved: (value) => _make = value!,
              ),
              TextFormField(
                initialValue: _model,
                decoration: const InputDecoration(labelText: 'Model'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a model' : null,
                onSaved: (value) => _model = value!,
              ),
              TextFormField(
                initialValue: _chassisNumber,
                decoration: const InputDecoration(labelText: 'Chassis Number (optional)'),
                onSaved: (value) => _chassisNumber = value,
              ),
              TextFormField(
                initialValue: _engineNumber,
                decoration: const InputDecoration(labelText: 'Engine Number (optional)'),
                onSaved: (value) => _engineNumber = value,
              ),
              TextFormField(
                initialValue: _location,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a location' : null,
                onSaved: (value) => _location = value!,
              ),
              TextFormField(
                initialValue: _driver,
                decoration: const InputDecoration(labelText: 'Driver (optional)'),
                onSaved: (value) => _driver = value,
              ),
              DropdownButtonFormField<String>(
                value: _condition,
                decoration: const InputDecoration(labelText: 'Condition'),
                items: ['Available', 'Good', 'Needs Repair', 'In Service']
                    .map(
                      (label) =>
                          DropdownMenuItem(value: label, child: Text(label)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _condition = value!;
                  });
                },
              ),
              TextFormField(
                initialValue: _details,
                decoration: const InputDecoration(labelText: 'Details (optional)'),
                onSaved: (value) => _details = value,
              ),
            ],
          ),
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
              final user = FirebaseAuth.instance.currentUser;
              final vehicle = Vehicle(
                id: widget.vehicle?.id ?? '',
                number: _number,
                departmentNumber: _departmentNumber,
                make: _make,
                model: _model,
                chassisNumber: _chassisNumber,
                engineNumber: _engineNumber,
                location: _location,
                driver: _driver,
                condition: _condition,
                details: _details,
                createdBy: widget.vehicle?.createdBy ?? user!.uid,
                lastUpdated: Timestamp.now(),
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
