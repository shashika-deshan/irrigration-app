
import 'package:flutter/material.dart';
import 'package:myapp/models/machine.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddEditMachineScreen extends StatefulWidget {
  final Machine? machine;

  const AddEditMachineScreen({super.key, this.machine});

  @override
  State<AddEditMachineScreen> createState() => _AddEditMachineScreenState();
}

class _AddEditMachineScreenState extends State<AddEditMachineScreen> {
  final _formKey = GlobalKey<FormState>();
  late String? _number;
  late String _departmentNumber;
  late String _make;
  late String _model;
  late String? _serialNumber;
  late String? _engineNumber;
  late String _location;
  late String? _operator;
  late String _condition;
  late String? _details;

  final _conditionOptions = ['Available', 'Unavailable', 'Under Repair'];

  @override
  void initState() {
    super.initState();
    _number = widget.machine?.number;
    _departmentNumber = widget.machine?.departmentNumber ?? '';
    _make = widget.machine?.make ?? '';
    _model = widget.machine?.model ?? '';
    _serialNumber = widget.machine?.serialNumber;
    _engineNumber = widget.machine?.engineNumber;
    _location = widget.machine?.location ?? '';
    _operator = widget.machine?.operator;
    _condition = widget.machine?.condition ?? 'Available';
    _details = widget.machine?.details;

    if (!_conditionOptions.contains(_condition)) {
      _condition = 'Available';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.machine == null ? 'Add Machine' : 'Edit Machine'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: _number,
                decoration: const InputDecoration(labelText: 'Machine Number (optional)'),
                onSaved: (value) => _number = value,
              ),
              TextFormField(
                initialValue: _departmentNumber,
                decoration: const InputDecoration(labelText: 'Department Number'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a department number' : null,
                onSaved: (value) => _departmentNumber = value!,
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
                initialValue: _serialNumber,
                decoration: const InputDecoration(labelText: 'Serial Number (optional)'),
                onSaved: (value) => _serialNumber = value,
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
                    value!.isEmpty ? 'Please enter the location' : null,
                onSaved: (value) => _location = value!,
              ),
              TextFormField(
                initialValue: _operator,
                decoration: const InputDecoration(labelText: 'Operator (optional)'),
                onSaved: (value) => _operator = value,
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

                    final machineData = Machine(
                      id: widget.machine?.id ?? '',
                      number: _number,
                      departmentNumber: _departmentNumber,
                      make: _make,
                      model: _model,
                      serialNumber: _serialNumber,
                      engineNumber: _engineNumber,
                      location: _location,
                      operator: _operator,
                      condition: _condition,
                      details: _details,
                      createdBy: widget.machine?.createdBy ?? user?.email ?? '',
                      lastUpdated: Timestamp.now(),
                    );

                    if (widget.machine == null) {
                      firestoreService.addMachine(machineData);
                    } else {
                      firestoreService.updateMachine(machineData);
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
