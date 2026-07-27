import 'package:flutter/material.dart';
import './src/features/pages/employee_registration_page.dart';

void main() {
  runApp(const TSaludApp());
}

class TSaludApp extends StatelessWidget {
  const TSaludApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jornada T-Salud',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1557C8)),
      ),
      home: const EmployeeRegistrationPage(),
    );
  }
}
