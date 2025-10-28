
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/permissions_service.dart';
import '../screens/admin/admin_home_screen.dart';
import '../screens/user/home_screen.dart';
import 'login_view.dart';
import 'unauthorized_view.dart';

class AuthWrapper extends StatelessWidget {
  final bool isAdmin;

  const AuthWrapper({super.key, this.isAdmin = false});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final permissionsService = PermissionsService();

    return StreamBuilder<User?>(
      stream: authService.user,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;

          if (isAdmin) {
            if (user == null) {
              // Not logged in, show login page
              return const LoginView();
            } else {
              // Logged in, check for admin permissions
              return FutureBuilder<bool>(
                future: permissionsService.isAdmin(user.email!),
                builder: (context, adminSnapshot) {
                  if (adminSnapshot.connectionState == ConnectionState.waiting) {
                    return const Scaffold(body: Center(child: CircularProgressIndicator()));
                  }
                  if (adminSnapshot.data == true) {
                    // User is an admin, show the admin home screen
                    return const AdminHomeScreen();
                  } else {
                    // User is not an admin, show unauthorized view
                    return const UnauthorizedView();
                  }
                },
              );
            }
          } else {
            // For regular users
            if (user == null) {
              return const LoginView();
            } else {
              return const HomeScreen();
            }
          }
        } else {
          // Show a loading indicator while checking auth state
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}
