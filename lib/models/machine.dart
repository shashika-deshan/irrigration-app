
import 'package:cloud_firestore/cloud_firestore.dart';

class Machine {
  final String id;
  final String? number;
  final String departmentNumber;
  final String make;
  final String model;
  final String? serialNumber;
  final String? engineNumber;
  final String location;
  final String? operator;
  final String condition;
  final String? details;
  final String createdBy;
  final Timestamp lastUpdated;

  Machine({
    required this.id,
    this.number,
    required this.departmentNumber,
    required this.make,
    required this.model,
    this.serialNumber,
    this.engineNumber,
    required this.location,
    this.operator,
    required this.condition,
    this.details,
    required this.createdBy,
    required this.lastUpdated,
  });

  factory Machine.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Machine(
      id: doc.id,
      number: data['number'],
      departmentNumber: data['departmentNumber'] ?? '',
      make: data['make'] ?? '',
      model: data['model'] ?? '',
      serialNumber: data['serialNumber'],
      engineNumber: data['engineNumber'],
      location: data['location'] ?? '',
      operator: data['operator'],
      condition: data['condition'] ?? '',
      details: data['details'],
      createdBy: data['createdBy'] ?? '',
      lastUpdated: data['lastUpdated'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'departmentNumber': departmentNumber,
      'make': make,
      'model': model,
      'serialNumber': serialNumber,
      'engineNumber': engineNumber,
      'location': location,
      'operator': operator,
      'condition': condition,
      'details': details,
      'createdBy': createdBy,
      'lastUpdated': lastUpdated,
    };
  }
}
