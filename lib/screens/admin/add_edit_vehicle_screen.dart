
import 'package:flutter/material.dart';
import 'package:myapp/models/vehicle.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddEditVehicleScreen extends StatefulWidget {
  final Vehicle? vehicle;

  const AddEditVehicleScreen({super.key, this.vehicle});

  @override
  State<AddEditVehicleScreen> createState() => _AddEditVehicleScreenState();
}

class _AddEditVehicleScreenState extends State<AddEditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _number;
  late String? _departmentNumber;
  late String _make;
  late String _model;
  late String? _chassisNumber;
  late String? _engineNumber;
  late String _location;
  late String? _driver;
  late String _condition;
  late String? _details;

  final _conditionOptions = ['Available', 'Unavailable', 'Under Repair'];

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

    // Ensure _condition is one of the valid options
    if (!_conditionOptions.contains(_condition)) {
      _condition = 'Available';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.vehicle == null ? 'Add Vehicle' : 'Edit Vehicle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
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
                decoration:
                    const InputDecoration(labelText: 'Department Number (optional)'),
                onSaved: (value) => _departmentNumber = value,
              ),
              TextFormField(
                initialValue: _make,
                decoration: const InputDecoration(labelText: 'Make'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter the make' : null,
                onSaved: (value) => _make = value!,
              ),
              TextFormField(
                initialValue: _model,
                decoration: const InputDecoration(labelText: 'Model'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter the model' : null,
                onSaved: (value) => _model = value!,
              ),
              TextFormField(
                initialValue: _chassisNumber,
                decoration:
                    const InputDecoration(labelText: 'Chassis Number (optional)'),
                onSaved: (value) => _chassisNumber = value,
              ),
              TextFormField(
                initialValue: _engineNumber,
                decoration:
                    const InputDecoration(labelText: 'Engine Number (optional)'),
                onSaved: (value) => _engineNumber = value,
              ),
              TextFormField(
                initialValue: _location,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter the location' : null,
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
                items: _conditionOptions.map((String condition) {
                  return DropdownMenuItem<String>(
                    value: condition,
                    child: Text(condition),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _condition = newValue!;
                  });
                },
              ),
              TextFormField(
                initialValue: _details,
                decoration: const InputDecoration(labelText: 'Details (optional)'),
                onSaved: (value) => _details = value,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final firestoreService =
                        Provider.of<FirestoreService>(context, listen: false);
                    final user = FirebaseAuth.instance.currentUser;
                    
                    final vehicleData = Vehicle(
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
                      createdBy: widget.vehicle?.createdBy ?? user?.email ?? '',
                      lastUpdated: Timestamp.now(),
                    );

                    if (widget.vehicle == null) {
                      firestoreService.addVehicle(vehicleData);
                    } else {
                      firestoreService.updateVehicle(vehicleData);
                    }
                    Navigator.pop(context);
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
