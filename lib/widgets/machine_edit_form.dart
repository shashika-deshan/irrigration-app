
import 'package:flutter/material.dart';
import 'package:myapp/models/machine.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MachineEditForm extends StatefulWidget {
  final Machine? machine;

  const MachineEditForm({super.key, this.machine});

  @override
  State<MachineEditForm> createState() => _MachineEditFormState();
}

class _MachineEditFormState extends State<MachineEditForm> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();

  String? _number;
  late String _departmentNumber;
  late String _make;
  late String _model;
  String? _serialNumber;
  String? _engineNumber;
  late String _location;
  String? _operator;
  late String _condition;
  String? _details;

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
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.machine == null ? 'Add Machine' : 'Edit Machine'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                    value!.isEmpty ? 'Please enter a location' : null,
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
              final machine = Machine(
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
                createdBy: widget.machine?.createdBy ?? user!.uid,
                lastUpdated: Timestamp.now(),
              );
              if (widget.machine == null) {
                await _firestoreService.addMachine(machine);
              } else {
                await _firestoreService.updateMachine(machine);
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
