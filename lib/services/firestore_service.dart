
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/Vehicle.dart';
import '../models/Machine.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Vehicle operations
  Stream<List<Vehicle>> getVehicles() {
    return _db.collection('vehicles').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Vehicle.fromMap(doc.id, doc.data())).toList());
  }

  Future<void> addVehicle(Vehicle vehicle) {
    return _db.collection('vehicles').add(vehicle.toMap());
  }

  Future<void> updateVehicle(Vehicle vehicle) {
    return _db.collection('vehicles').doc(vehicle.id).update(vehicle.toMap());
  }

  Future<void> deleteVehicle(String vehicleId) {
    return _db.collection('vehicles').doc(vehicleId).delete();
  }

  // Machine operations
  Stream<List<Machine>> getMachines() {
    return _db.collection('machines').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Machine.fromMap(doc.id, doc.data())).toList());
  }

  Future<void> addMachine(Machine machine) {
    return _db.collection('machines').add(machine.toMap());
  }

  Future<void> updateMachine(Machine machine) {
    return _db.collection('machines').doc(machine.id).update(machine.toMap());
  }

  Future<void> deleteMachine(String machineId) {
    return _db.collection('machines').doc(machineId).delete();
  }
}
