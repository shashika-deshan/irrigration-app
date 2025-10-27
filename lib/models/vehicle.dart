
class Vehicle {
  final String id;
  final String name;
  final String driver;
  final String numberPlate;
  final String status;

  Vehicle({
    required this.id,
    required this.name,
    required this.driver,
    required this.numberPlate,
    required this.status,
  });

  factory Vehicle.fromMap(String id, Map<String, dynamic> data) {
    return Vehicle(
      id: id,
      name: data['name'] ?? '',
      driver: data['driver'] ?? '',
      numberPlate: data['numberPlate'] ?? '',
      status: data['status'] ?? 'available',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'driver': driver,
      'numberPlate': numberPlate,
      'status': status,
    };
  }
}
