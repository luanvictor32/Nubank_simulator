import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const NubankSimulatorApp());
}

class NubankSimulatorApp extends StatelessWidget {
  const NubankSimulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nubank Simulator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const LoginScreen(),
    );
  }
}