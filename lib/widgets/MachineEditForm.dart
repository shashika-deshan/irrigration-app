
import 'package:flutter/material.dart';
import 'package:untitled/models/Machine.dart';
import 'package:untitled/services/FirestoreService.dart';

class MachineEditForm extends StatefulWidget {
  final Machine? machine;

  const MachineEditForm({super.key, this.machine});

  @override
  State<MachineEditForm> createState() => _MachineEditFormState();
}

class _MachineEditFormState extends State<MachineEditForm> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();

  late String _name;
  late String _operator;
  late String _status;

  @override
  void initState() {
    super.initState();
    _name = widget.machine?.name ?? '';
    _operator = widget.machine?.operator ?? '';
    _status = widget.machine?.status ?? 'available';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.machine == null ? 'Add Machine' : 'Edit Machine'),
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
              initialValue: _operator,
              decoration: const InputDecoration(labelText: 'Operator'),
              validator: (value) =>
                  value!.isEmpty ? 'Please enter an operator' : null,
              onSaved: (value) => _operator = value!,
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
              final machine = Machine(
                id: widget.machine?.id ?? '',
                name: _name,
                operator: _operator,
                status: _status,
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
