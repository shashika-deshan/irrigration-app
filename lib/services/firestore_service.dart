import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/models/vehicle.dart';
import 'package:myapp/models/machine.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Vehicle operations
  Stream<List<Vehicle>> getVehicles() {
    return _db.collection('vehicles').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Vehicle.fromFirestore(doc))
              .toList(),
        );
  }

  Future<void> addVehicle(Vehicle vehicle) {
    return _db.collection('vehicles').add(vehicle.toJson());
  }

  Future<void> updateVehicle(Vehicle vehicle) {
    return _db.collection('vehicles').doc(vehicle.id).update(vehicle.toJson());
  }

  Future<void> deleteVehicle(String vehicleId) {
    return _db.collection('vehicles').doc(vehicleId).delete();
  }

  // Machine operations
  Stream<List<Machine>> getMachines() {
    return _db.collection('machines').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Machine.fromFirestore(doc))
              .toList(),
        );
  }

  Future<void> addMachine(Machine machine) {
    return _db.collection('machines').add(machine.toJson());
  }

  Future<void> updateMachine(Machine machine) {
    return _db.collection('machines').doc(machine.id).update(machine.toJson());
  }

  Future<void> deleteMachine(String machineId) {
    return _db.collection('machines').doc(machineId).delete();
  }
}
