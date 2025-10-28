
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:myapp/screens/user/home_screen.dart';
import 'package:myapp/screens/authenticate/authenticate_screen.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);

    if (user == null) {
      return const AuthenticateScreen();
    } else {
      return const HomeScreen();
    }
  }
}
