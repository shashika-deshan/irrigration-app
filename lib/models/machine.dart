
class Machine {
  final String id;
  final String name;
  final String operator;
  final String status;

  Machine({
    required this.id,
    required this.name,
    required this.operator,
    required this.status,
  });

  factory Machine.fromMap(String id, Map<String, dynamic> data) {
    return Machine(
      id: id,
      name: data['name'] ?? '',
      operator: data['operator'] ?? '',
      status: data['status'] ?? 'available',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'operator': operator,
      'status': status,
    };
  }
}
