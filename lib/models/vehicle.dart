
import 'package:cloud_firestore/cloud_firestore.dart';

class Vehicle {
  final String id;
  final String number;
  final String? departmentNumber;
  final String make;
  final String model;
  final String? chassisNumber;
  final String? engineNumber;
  final String location;
  final String? driver;
  final String condition;
  final String? details;
  final String createdBy;
  final Timestamp lastUpdated;

  Vehicle({
    required this.id,
    required this.number,
    this.departmentNumber,
    required this.make,
    required this.model,
    this.chassisNumber,
    this.engineNumber,
    required this.location,
    this.driver,
    required this.condition,
    this.details,
    required this.createdBy,
    required this.lastUpdated,
  });

  factory Vehicle.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Vehicle(
      id: doc.id,
      number: data['number'] ?? '',
      departmentNumber: data['departmentNumber'],
      make: data['make'] ?? '',
      model: data['model'] ?? '',
      chassisNumber: data['chassisNumber'],
      engineNumber: data['engineNumber'],
      location: data['location'] ?? '',
      driver: data['driver'],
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
      'chassisNumber': chassisNumber,
      'engineNumber': engineNumber,
      'location': location,
      'driver': driver,
      'condition': condition,
      'details': details,
      'createdBy': createdBy,
      'lastUpdated': lastUpdated,
    };
  }
}
