import 'package:flutter/material.dart';
import 'app_state.dart';
import 'auth/login_screen.dart';
import 'home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  /// Single source of truth for the entire app.
  final AppState appState = AppState();

  @override
  void initState() {
    super.initState();
    // Wire the AppState callback so any mutation triggers a rebuild here.
    appState.onChanged = () => setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banking App',
      theme: ThemeData(
        primaryColor: const Color(0xFF1E3ABA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3ABA)),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      // Swap between login and home based on auth state.
      home: appState.isLoggedIn
          ? MyHomePage(
              appState: appState,
              onLogout: () => appState.logout(),
            )
          : LoginScreen(
              appState: appState,
              onLoginSuccess: () => setState(() {}),
            ),
    );
  }
}
