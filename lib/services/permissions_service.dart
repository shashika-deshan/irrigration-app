import 'package:cloud_firestore/cloud_firestore.dart';

class PermissionsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> isAdmin(String email) async {
    try {
      final doc = await _firestore.collection('permissions').doc('admins').get();
      if (doc.exists) {
        final List<dynamic> adminEmails = doc.data()?['emails'] ?? [];
        return adminEmails.contains(email);
      } else {
        // If the document doesn't exist, no one is an admin
        return false;
      }
    } catch (e) {
      print('Error checking admin status: $e');
      return false;
    }
  }
}
