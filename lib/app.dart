import 'package:flutter/material.dart';
import 'auth/auth_gate.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Colors.indigo;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Staff Management',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: color),
      ),
      home: const AuthGate(),
    );
  }
}