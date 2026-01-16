import 'package:flutter/material.dart';
import 'screens/manger/manager_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental App',
      home: const ManagerDashboardScreen(),
    );
  }
}
