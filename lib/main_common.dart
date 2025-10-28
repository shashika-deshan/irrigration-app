import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:myapp/admin_app.dart';
import 'package:myapp/firebase_options.dart';
import 'package:myapp/user_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Determine which app to run based on the flavor
  const flavor = String.fromEnvironment('appFlavor');

  if (flavor == 'admin') {
    runApp(const AdminApp());
  } else {
    runApp(const UserApp());
  }
}
