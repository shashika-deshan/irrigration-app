import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/screens/admin/admin_home_screen.dart';
import 'package:myapp/screens/authenticate/authenticate_screen.dart';
import 'package:myapp/theme/theme_provider.dart';
import 'package:myapp/theme/themes.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        StreamProvider<User?>.value(
          value: AuthService().user,
          initialData: null,
        ),
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'IrrigoTrack Admin',
            theme: lightTheme, // You might want to create a separate admin theme
            darkTheme: darkTheme,
            themeMode: themeProvider.themeMode,
            home: const AdminWrapper(),
          );
        },
      ),
    );
  }
}

class AdminWrapper extends StatelessWidget {
  const AdminWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);

    if (user == null) {
      return const AuthenticateScreen();
    } else {
      // You might want to add a role-based check here
      return const AdminHomeScreen();
    }
  }
}
